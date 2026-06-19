import 'package:flutter/material.dart';

/// アプリ全体で使うカラーを定義するクラス
class AppColors {
  // メインカラー（紫：ビザ・ホーム画面）
  static const Color primary = Color(0xFF534AB7);
  static const Color primaryLight = Color(0xFFEEEDFE);
  static const Color primaryDark = Color(0xFF3C3489);

  // 緑（病院ガイド画面）
  static const Color green = Color(0xFF1D9E75);
  static const Color greenLight = Color(0xFFE1F5EE);

  // オレンジ（給料計算画面）
  static const Color amber = Color(0xFFBA7517);
  static const Color amberLight = Color(0xFFFAEEDA);

  // 広告バナー
  static const Color adBackground = Color(0xFFFAEEDA);
  static const Color adBorder = Color(0xFFEF9F27);
  static const Color adLabel = Color(0xFF412402);
}
