import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/currency_model.dart';

/// 為替レートの取得・キャッシュ管理を担当するサービス
///
/// 使用API：open.er-api.com（完全無料・キー不要）
/// → https://open.er-api.com/v6/latest/JPY
///
/// レートは1日1回キャッシュし、APIリクエスト数を抑える
class CurrencyService {
  // SharedPreferencesのキー名
  static const String _cacheKeyPrefix = 'currency_rate_';
  static const String _cacheTimePrefix = 'currency_rate_time_';

  /// 指定した通貨コードの対JPYレートを取得する（1日キャッシュあり）
  static Future<CurrencyRate?> getRateForCurrency(String currencyCode) async {
    // キャッシュが有効であればキャッシュから返す
    final cached = await _getFromCache(currencyCode);
    if (cached != null) {
      return cached;
    }

    // キャッシュがない or 古い場合はAPIから取得する
    return await _fetchFromApi(currencyCode);
  }

  /// 言語コード（'my'/'vi'/'ne'など）から通貨レートを取得する
  /// 日本語・英語の場合はnullを返す（円表示のみ）
  static Future<CurrencyRate?> getRateForLocale(String localeCode) async {
    final currencyCode = localeToCurrencyCode[localeCode];
    if (currencyCode == null) return null; // 円のみ表示の言語

    return await getRateForCurrency(currencyCode);
  }

  /// APIからレートを取得する
  static Future<CurrencyRate?> _fetchFromApi(String currencyCode) async {
    try {
      // open.er-api.com（キー不要・完全無料）を使用
      // 1JPY基準のレートを取得する
      final url = Uri.parse(
        'https://open.er-api.com/v6/latest/JPY',
      );

      final response = await http.get(url).timeout(
        const Duration(seconds: 10),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final rates = data['rates'] as Map<String, dynamic>;

        if (!rates.containsKey(currencyCode)) {
          return null; // 対応していない通貨コード
        }

        final ratePerJpy = (rates[currencyCode] as num).toDouble();
        final master = currencyMaster[currencyCode];

        final rate = CurrencyRate(
          currencyCode: currencyCode,
          currencyName: master?['name'] ?? currencyCode,
          currencySymbol: master?['symbol'] ?? currencyCode,
          ratePerJpy: ratePerJpy,
          updatedAt: DateTime.now(),
        );

        // キャッシュに保存する
        await _saveToCache(rate);
        return rate;
      }
    } catch (e) {
      // 通信エラー・タイムアウト時はキャッシュの期限切れデータを返す（古くても使う）
      return await _getFromCache(currencyCode, ignoreExpiry: true);
    }
    return null;
  }

  /// キャッシュからレートを取得する
  /// [ignoreExpiry] : trueの場合は期限切れでも返す（エラー時のフォールバック）
  static Future<CurrencyRate?> _getFromCache(
    String currencyCode, {
    bool ignoreExpiry = false,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final timeKey = '$_cacheTimePrefix$currencyCode';
      final dataKey = '$_cacheKeyPrefix$currencyCode';

      final cachedTime = prefs.getInt(timeKey);
      final cachedData = prefs.getString(dataKey);

      if (cachedTime == null || cachedData == null) return null;

      final savedAt = DateTime.fromMillisecondsSinceEpoch(cachedTime);
      final isExpired = DateTime.now().difference(savedAt).inHours >= 24;

      // 期限切れかつignoreExpiryがfalseの場合はnullを返す
      if (isExpired && !ignoreExpiry) return null;

      return CurrencyRate.fromJson(
        json.decode(cachedData) as Map<String, dynamic>,
      );
    } catch (e) {
      return null;
    }
  }

  /// キャッシュにレートを保存する
  static Future<void> _saveToCache(CurrencyRate rate) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final timeKey = '$_cacheTimePrefix${rate.currencyCode}';
      final dataKey = '$_cacheKeyPrefix${rate.currencyCode}';

      await prefs.setInt(timeKey, DateTime.now().millisecondsSinceEpoch);
      await prefs.setString(dataKey, json.encode(rate.toJson()));
    } catch (e) {
      // キャッシュ保存失敗は無視する（次回またAPIから取得すればいい）
    }
  }

  /// 全通貨のキャッシュを一括クリアする（デバッグ用）
  static Future<void> clearAllCache() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys();
    for (final key in keys) {
      if (key.startsWith(_cacheKeyPrefix) || key.startsWith(_cacheTimePrefix)) {
        await prefs.remove(key);
      }
    }
  }
}
