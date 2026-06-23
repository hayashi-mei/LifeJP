import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'app.dart';

void main() async {
  // Flutterの初期化を確実に行う
  WidgetsFlutterBinding.ensureInitialized();

  // 環境変数ファイルを読み込む
  await dotenv.load(fileName: '.env');

  // Google Mobile Ads SDKを初期化する（アプリ起動時に1回だけ実行）
  await MobileAds.instance.initialize();

  // アプリを起動する
  runApp(const LifeJPApp());
}
