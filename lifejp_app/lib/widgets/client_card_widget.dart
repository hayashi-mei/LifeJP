import 'package:flutter/material.dart';

/// 詳細画面などに表示するクライアントPRカード（行政書士など）
class ClientCardWidget extends StatelessWidget {
  final String title;
  final String description;
  final Color backgroundColor;
  final Color borderColor;
  final Color titleColor;
  final Color descriptionColor;

  const ClientCardWidget({
    super.key,
    required this.title,
    required this.description,
    this.backgroundColor = const Color(0xFFF7F7F5),
    this.borderColor = const Color(0xFFE5E4DF),
    this.titleColor = const Color(0xFF333333),
    this.descriptionColor = const Color(0xFF666666),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFEF9F27),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'PR',
                  style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: Colors.white),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: titleColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: TextStyle(fontSize: 12, color: descriptionColor),
          ),
        ],
      ),
    );
  }
}
