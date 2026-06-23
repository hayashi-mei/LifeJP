import 'package:flutter/material.dart';

/// 言語設定をアプリ全体で共有するためのProvider
/// 給料計算画面など、どの画面からでも「今何語が選ばれているか」を取得できるようにする
class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('ja'); // デフォルトは日本語

  Locale get locale => _locale;

  /// 現在の言語コード（'ja'/'my'/'en'など）を返す
  String get localeCode => _locale.languageCode;

  /// 言語を変更する
  void setLocale(Locale locale) {
    if (_locale == locale) return; // 同じ言語なら何もしない
    _locale = locale;
    notifyListeners(); // 変更を全ウィジェットに通知する
  }
}
