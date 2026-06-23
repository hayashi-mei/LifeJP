import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'providers/locale_provider.dart';
import 'screens/language/language_screen.dart';
import 'constants/app_colors.dart';

class LifeJPApp extends StatelessWidget {
  const LifeJPApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // LocaleProviderをアプリ全体で使えるようにする
      create: (_) => LocaleProvider(),
      child: Consumer<LocaleProvider>(
        builder: (context, localeProvider, _) {
          return MaterialApp(
            title: 'LifeJP',
            debugShowCheckedModeBanner: false,
            locale: localeProvider.locale,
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
              Locale('vi'), // ベトナム語
              Locale('ne'), // ネパール語
            ],
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
              useMaterial3: true,
            ),
            home: LanguageScreen(
              // LocaleProviderのsetLocaleを渡す
              onLocaleChange: (locale) {
                context.read<LocaleProvider>().setLocale(locale);
              },
            ),
          );
        },
      ),
    );
  }
}
