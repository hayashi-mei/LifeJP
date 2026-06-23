import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// 在留期間文字列から表示色を返すユーティリティ
Color getDurationColor(String duration) {
  final normalized = duration.trim();

  if (_isUnlimited(normalized)) {
    return AppColors.green;
  }

  final months = _extractMonths(normalized);
  if (months == null) {
    return Colors.grey.shade600;
  }

  if (months <= 3) {
    return Colors.red.shade700;
  }
  if (months <= 12) {
    return AppColors.amber;
  }
  if (months <= 36) {
    return Colors.amber.shade300;
  }
  return AppColors.green;
}

/// 在留期間チップの背景色（文字色とのコントラスト確保）
Color getDurationBackgroundColor(String duration) {
  return getDurationColor(duration).withValues(alpha: 0.15);
}

bool _isUnlimited(String duration) {
  const unlimitedKeywords = ['無期限', 'unlimited', 'indefinite', 'အကန့်အသတ်မရှိ'];
  return unlimitedKeywords.any((keyword) => duration.toLowerCase().contains(keyword.toLowerCase()));
}

/// 期間文字列を月数に換算する（判定用）
int? _extractMonths(String duration) {
  final dayMatch = RegExp(r'(\d+)\s*日').firstMatch(duration);
  if (dayMatch != null) {
    final days = int.parse(dayMatch.group(1)!);
    return (days / 30).ceil().clamp(1, 999);
  }

  final monthMatch = RegExp(r'(\d+)\s*(?:ヶ月|か月|月)').firstMatch(duration);
  if (monthMatch != null) {
    return int.parse(monthMatch.group(1)!);
  }

  final yearMatch = RegExp(r'(\d+)\s*年').firstMatch(duration);
  if (yearMatch != null) {
    return int.parse(yearMatch.group(1)!) * 12;
  }

  return null;
}

/// チップの文字色（背景色に合わせて調整）
Color getDurationTextColor(String duration) {
  final base = getDurationColor(duration);
  if (base == Colors.amber.shade300) {
    return Colors.brown.shade700;
  }
  return base;
}
