import 'package:flutter/material.dart';

/// アプリ全体で使う共通ヘッダー
/// 各機能画面（給料計算・ビザ・病院）で使い回す
class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String subtitle; // 小さい文字（例：「給料・税金計算」）
  final String title; // 大きい文字（例：「手取りを計算する」）
  final Color backgroundColor; // 画面ごとのテーマカラー

  const CommonAppBar({
    super.key,
    required this.subtitle,
    required this.title,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      automaticallyImplyLeading: true, // 戻るボタンを自動表示
      foregroundColor: Colors.white,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            subtitle,
            style: const TextStyle(fontSize: 11, color: Colors.white70),
          ),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // PreferredSizeWidgetを実装するために必要（AppBarの高さを指定）
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 10);
}
