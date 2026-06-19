import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';
import 'screens/language/language_screen.dart';
import 'constants/app_colors.dart';

class LifeJPApp extends StatefulWidget {
  const LifeJPApp({super.key});

  @override
  State<LifeJPApp> createState() => _LifeJPAppState();
}

class _LifeJPAppState extends State<LifeJPApp> {
  // 現在選択されている言語（デフォルトは日本語）
  Locale _locale = const Locale('ja');

  // 言語を切り替えるメソッド
  void _changeLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LifeJP',
      debugShowCheckedModeBanner: false,

      // 多言語対応の設定
      locale: _locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ja'), // 日本語
        Locale('en'), // 英語
        Locale('my'), // ミャンマー語
      ],

      // テーマ設定
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
        ),
        useMaterial3: true,
      ),

      // 最初に表示する画面（言語選択画面）
      home: LanguageScreen(onLocaleChange: _changeLocale),
    );
  }
}
