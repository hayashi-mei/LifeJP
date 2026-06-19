// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'LifeJP';

  @override
  String get selectLanguage => '言語を選んでください';

  @override
  String get home => 'ホーム';

  @override
  String get visaChecker => 'ビザチェッカー';

  @override
  String get hospitalGuide => '病院ガイド';

  @override
  String get salaryCalculator => '給料・税金計算';

  @override
  String get calculate => '計算する';

  @override
  String get result => '計算結果';

  @override
  String get takeHomePay => '月の手取り（目安）';

  @override
  String get totalSalary => '総支給額';

  @override
  String get healthInsurance => '健康保険';

  @override
  String get pension => '厚生年金';

  @override
  String get employmentInsurance => '雇用保険';

  @override
  String get incomeTax => '所得税';

  @override
  String get residentTax => '住民税（目安）';

  @override
  String get consultTaxAccountant => '税理士に相談する';

  @override
  String get disclaimer => 'この計算結果はあくまで目安です。正確な情報は税理士にご相談ください。';
}
