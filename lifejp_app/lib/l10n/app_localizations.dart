import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_my.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('my')
  ];

  /// No description provided for @appName.
  ///
  /// In ja, this message translates to:
  /// **'LifeJP'**
  String get appName;

  /// No description provided for @selectLanguage.
  ///
  /// In ja, this message translates to:
  /// **'言語を選んでください'**
  String get selectLanguage;

  /// No description provided for @home.
  ///
  /// In ja, this message translates to:
  /// **'ホーム'**
  String get home;

  /// No description provided for @visaChecker.
  ///
  /// In ja, this message translates to:
  /// **'ビザチェッカー'**
  String get visaChecker;

  /// No description provided for @hospitalGuide.
  ///
  /// In ja, this message translates to:
  /// **'病院ガイド'**
  String get hospitalGuide;

  /// No description provided for @salaryCalculator.
  ///
  /// In ja, this message translates to:
  /// **'給料・税金計算'**
  String get salaryCalculator;

  /// No description provided for @calculate.
  ///
  /// In ja, this message translates to:
  /// **'計算する'**
  String get calculate;

  /// No description provided for @result.
  ///
  /// In ja, this message translates to:
  /// **'計算結果'**
  String get result;

  /// No description provided for @takeHomePay.
  ///
  /// In ja, this message translates to:
  /// **'月の手取り（目安）'**
  String get takeHomePay;

  /// No description provided for @totalSalary.
  ///
  /// In ja, this message translates to:
  /// **'総支給額'**
  String get totalSalary;

  /// No description provided for @healthInsurance.
  ///
  /// In ja, this message translates to:
  /// **'健康保険'**
  String get healthInsurance;

  /// No description provided for @pension.
  ///
  /// In ja, this message translates to:
  /// **'厚生年金'**
  String get pension;

  /// No description provided for @employmentInsurance.
  ///
  /// In ja, this message translates to:
  /// **'雇用保険'**
  String get employmentInsurance;

  /// No description provided for @incomeTax.
  ///
  /// In ja, this message translates to:
  /// **'所得税'**
  String get incomeTax;

  /// No description provided for @residentTax.
  ///
  /// In ja, this message translates to:
  /// **'住民税（目安）'**
  String get residentTax;

  /// No description provided for @consultTaxAccountant.
  ///
  /// In ja, this message translates to:
  /// **'税理士に相談する'**
  String get consultTaxAccountant;

  /// No description provided for @disclaimer.
  ///
  /// In ja, this message translates to:
  /// **'この計算結果はあくまで目安です。正確な情報は税理士にご相談ください。'**
  String get disclaimer;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'my'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'my':
      return AppLocalizationsMy();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
