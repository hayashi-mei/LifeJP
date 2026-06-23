import 'dart:async';
import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import '../models/hospital_model.dart';
import 'location_service.dart';

/// Google Places APIを使った病院検索サービス
class HospitalService {
  /// APIリクエストのタイムアウト（秒）
  static const Duration _requestTimeout = Duration(seconds: 15);

  /// 現在地周辺の病院を検索する
  /// [radiusKm] : 検索半径（km）
  /// [filter]   : 診療科目フィルター
  static Future<List<Hospital>> searchNearbyHospitals({
    required double latitude,
    required double longitude,
    double radiusKm = 3.0,
    HospitalFilter filter = HospitalFilter.all,
  }) async {
    final apiKey = dotenv.env['GOOGLE_MAPS_API_KEY'] ?? '';
    if (apiKey.isEmpty) {
      // APIキー未設定の場合は即座に空リストを返す（ネットワーク待ちを防ぐ）
      return [];
    }

    final radiusMeters = (radiusKm * 1000).toInt();

    // フィルターに応じてキーワードを変える
    final keyword = _getKeywordForFilter(filter);

    // Google Places API Nearby Search エンドポイント
    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/place/nearbysearch/json'
      '?location=$latitude,$longitude'
      '&radius=$radiusMeters'
      '&type=hospital'
      '${keyword.isNotEmpty ? '&keyword=$keyword' : ''}'
      '&language=ja'
      '&key=$apiKey',
    );

    try {
      final response = await http.get(url).timeout(_requestTimeout);

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final results = data['results'];

        // APIエラーまたは結果がない場合
        if (results is! List || results.isEmpty) {
          return [];
        }

        // 各病院データを Hospital オブジェクトに変換する
        final hospitals = <Hospital>[];
        for (final place in results) {
          if (place is! Map<String, dynamic>) continue;
          try {
            final location = place['geometry']?['location'];
            if (location is! Map) continue;

            final lat = _toDouble(location['lat']);
            final lng = _toDouble(location['lng']);
            if (lat == null || lng == null) continue;

            final distance = LocationService.calculateDistance(
              latitude,
              longitude,
              lat,
              lng,
            );
            hospitals.add(Hospital.fromPlacesApi(place, distance));
          } catch (_) {
            // 1件のパース失敗はスキップして続行
            continue;
          }
        }

        // 多言語フィルターはクライアント側で絞り込み（将来的にDB連携）
        if (filter == HospitalFilter.multilingual) {
          final filtered = hospitals.where((h) => h.isMultilingual).toList();
          filtered.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
          return filtered;
        }

        hospitals.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
        return hospitals;
      }
    } on TimeoutException {
      // タイムアウト時は空リストを返す
    } catch (_) {
      // エラー時は空リストを返す
    }
    return [];
  }

  /// JSONの数値（int / double）を double に変換する
  static double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is num) return value.toDouble();
    return null;
  }

  /// フィルターに対応するGoogle Places APIのキーワードを返す
  static String _getKeywordForFilter(HospitalFilter filter) {
    switch (filter) {
      case HospitalFilter.dental:
        return '歯科';
      case HospitalFilter.pediatric:
        return '小児科';
      case HospitalFilter.gynecology:
        return '産婦人科';
      case HospitalFilter.mental:
        return '精神科';
      case HospitalFilter.emergency:
        return '救急';
      case HospitalFilter.multilingual:
        return '多言語';
      default:
        return '';
    }
  }
}
