import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// 画面下部に固定表示するGoogle AdMob広告バナー（本実装版）
/// OSごとに正しい広告ユニットIDを使い分ける
class AdBannerWidget extends StatefulWidget {
  const AdBannerWidget({super.key});

  @override
  State<AdBannerWidget> createState() => _AdBannerWidgetState();
}

class _AdBannerWidgetState extends State<AdBannerWidget> {
  BannerAd? _bannerAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadBannerAd();
  }

  /// OS（iOS / Android）に応じた広告ユニットIDを取得する
  String _getAdUnitId() {
    if (Platform.isIOS) {
      return dotenv.env['ADMOB_BANNER_ID_IOS'] ?? '';
    } else {
      return dotenv.env['ADMOB_BANNER_ID_ANDROID'] ?? '';
    }
  }

  /// バナー広告を読み込む
  void _loadBannerAd() {
    final adUnitId = _getAdUnitId();

    // IDが設定されていない場合は広告を読み込まない（エラー防止）
    if (adUnitId.isEmpty) {
      return;
    }

    _bannerAd = BannerAd(
      adUnitId: adUnitId,
      size: AdSize.banner, // 320x50の標準バナーサイズ
      request: const AdRequest(),
      listener: BannerAdListener(
        // 広告読み込み成功時
        onAdLoaded: (ad) {
          setState(() => _isAdLoaded = true);
        },
        // 広告読み込み失敗時（ネット接続なし・在庫なしなど）
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          setState(() {});
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    // 画面破棄時に広告も破棄してメモリリークを防ぐ
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 広告が正常に読み込めた場合は本物の広告を表示
    if (_isAdLoaded && _bannerAd != null) {
      return SizedBox(
        width: _bannerAd!.size.width.toDouble(),
        height: _bannerAd!.size.height.toDouble(),
        child: AdWidget(ad: _bannerAd!),
      );
    }

    // 読み込み失敗 or 読み込み中は、高さを保った空のプレースホルダーを表示
    // （広告がない間も画面のレイアウトが崩れないようにするため）
    return const SizedBox(height: 50);
  }
}
