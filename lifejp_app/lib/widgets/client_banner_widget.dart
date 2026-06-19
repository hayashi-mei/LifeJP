import 'package:flutter/material.dart';

/// 各機能画面のヘッダー直下に表示するクライアント広告バナー
/// 例：行政書士・税理士・病院などのPR枠
class ClientBannerWidget extends StatelessWidget {
  final String text; // 表示するPR文言（例：「確定申告サポート 佐藤税理士事務所」）
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;

  const ClientBannerWidget({
    super.key,
    required this.text,
    this.backgroundColor = const Color(0xFFFAEEDA),
    this.borderColor = const Color(0xFFEF9F27),
    this.textColor = const Color(0xFF633806),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(color: borderColor, width: 0.5),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
            decoration: BoxDecoration(
              color: borderColor,
              borderRadius: BorderRadius.circular(3),
            ),
            child: const Text(
              'PR',
              style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: Colors.white),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 11, color: textColor),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
