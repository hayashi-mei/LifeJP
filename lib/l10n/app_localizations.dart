import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_my.dart';
import 'app_localizations_ne.dart';
import 'app_localizations_vi.dart';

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
    Locale('my'),
    Locale('ne'),
    Locale('vi')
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

  /// No description provided for @whatWouldYouLikeToDo.
  ///
  /// In ja, this message translates to:
  /// **'何をしますか？'**
  String get whatWouldYouLikeToDo;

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

  /// No description provided for @visaCheckerDesc.
  ///
  /// In ja, this message translates to:
  /// **'在留資格を確認する'**
  String get visaCheckerDesc;

  /// No description provided for @hospitalGuide.
  ///
  /// In ja, this message translates to:
  /// **'病院ガイド'**
  String get hospitalGuide;

  /// No description provided for @hospitalGuideDesc.
  ///
  /// In ja, this message translates to:
  /// **'近くの病院を探す'**
  String get hospitalGuideDesc;

  /// No description provided for @salaryCalculator.
  ///
  /// In ja, this message translates to:
  /// **'給料・税金計算'**
  String get salaryCalculator;

  /// No description provided for @salaryCalculatorDesc.
  ///
  /// In ja, this message translates to:
  /// **'手取りを計算する'**
  String get salaryCalculatorDesc;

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

  /// No description provided for @calculateTakeHome.
  ///
  /// In ja, this message translates to:
  /// **'手取りを計算する'**
  String get calculateTakeHome;

  /// No description provided for @calculateFromJuminzei.
  ///
  /// In ja, this message translates to:
  /// **'住民税から年収を逆算'**
  String get calculateFromJuminzei;

  /// No description provided for @tabTakeHome.
  ///
  /// In ja, this message translates to:
  /// **'手取り計算'**
  String get tabTakeHome;

  /// No description provided for @tabJuminzei.
  ///
  /// In ja, this message translates to:
  /// **'住民税逆算'**
  String get tabJuminzei;

  /// No description provided for @salaryType.
  ///
  /// In ja, this message translates to:
  /// **'給与形態'**
  String get salaryType;

  /// No description provided for @salaryTypeMonthly.
  ///
  /// In ja, this message translates to:
  /// **'月給'**
  String get salaryTypeMonthly;

  /// No description provided for @salaryTypeHourly.
  ///
  /// In ja, this message translates to:
  /// **'時給'**
  String get salaryTypeHourly;

  /// No description provided for @salaryTypeDaily.
  ///
  /// In ja, this message translates to:
  /// **'日給'**
  String get salaryTypeDaily;

  /// No description provided for @salaryTypeAnnual.
  ///
  /// In ja, this message translates to:
  /// **'年俸'**
  String get salaryTypeAnnual;

  /// No description provided for @monthlyIncome.
  ///
  /// In ja, this message translates to:
  /// **'月収（交通費除く）'**
  String get monthlyIncome;

  /// No description provided for @commuteAllowance.
  ///
  /// In ja, this message translates to:
  /// **'交通費（非課税分）'**
  String get commuteAllowance;

  /// No description provided for @dependents.
  ///
  /// In ja, this message translates to:
  /// **'扶養家族の人数'**
  String get dependents;

  /// No description provided for @age.
  ///
  /// In ja, this message translates to:
  /// **'年齢'**
  String get age;

  /// No description provided for @monthlyJuminzei.
  ///
  /// In ja, this message translates to:
  /// **'毎月の住民税額'**
  String get monthlyJuminzei;

  /// No description provided for @prefecture.
  ///
  /// In ja, this message translates to:
  /// **'居住している都道府県'**
  String get prefecture;

  /// No description provided for @juminzeiNote.
  ///
  /// In ja, this message translates to:
  /// **'給与明細の「住民税」欄に記載されている金額を入力してください。前年の年収を推定します。'**
  String get juminzeiNote;

  /// No description provided for @calculateAnnualIncome.
  ///
  /// In ja, this message translates to:
  /// **'年収を逆算する'**
  String get calculateAnnualIncome;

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

  /// No description provided for @careInsurance.
  ///
  /// In ja, this message translates to:
  /// **'介護保険'**
  String get careInsurance;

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

  /// No description provided for @estimatedAnnualIncome.
  ///
  /// In ja, this message translates to:
  /// **'推定年収（前年）'**
  String get estimatedAnnualIncome;

  /// No description provided for @estimatedMonthlyIncome.
  ///
  /// In ja, this message translates to:
  /// **'推定月収'**
  String get estimatedMonthlyIncome;

  /// No description provided for @annualJuminzeiTotal.
  ///
  /// In ja, this message translates to:
  /// **'年間住民税合計'**
  String get annualJuminzeiTotal;

  /// No description provided for @shotokuwari.
  ///
  /// In ja, this message translates to:
  /// **'所得割（税率10%）'**
  String get shotokuwari;

  /// No description provided for @kintouwari.
  ///
  /// In ja, this message translates to:
  /// **'均等割（固定）'**
  String get kintouwari;

  /// No description provided for @taxableIncome.
  ///
  /// In ja, this message translates to:
  /// **'課税所得（推定）'**
  String get taxableIncome;

  /// No description provided for @salaryDeduction.
  ///
  /// In ja, this message translates to:
  /// **'給与所得控除（推定）'**
  String get salaryDeduction;

  /// No description provided for @juminzeiDisclaimer.
  ///
  /// In ja, this message translates to:
  /// **'この結果はあくまで目安です。実際の年収は控除内容により異なります。'**
  String get juminzeiDisclaimer;

  /// No description provided for @errorInvalidSalary.
  ///
  /// In ja, this message translates to:
  /// **'給与額を正しく入力してください'**
  String get errorInvalidSalary;

  /// No description provided for @errorInvalidAge.
  ///
  /// In ja, this message translates to:
  /// **'年齢は15〜80の範囲で入力してください'**
  String get errorInvalidAge;

  /// No description provided for @errorInvalidDependents.
  ///
  /// In ja, this message translates to:
  /// **'扶養人数は0〜10人の範囲で入力してください'**
  String get errorInvalidDependents;

  /// No description provided for @errorInvalidJuminzei.
  ///
  /// In ja, this message translates to:
  /// **'住民税額を正しく入力してください'**
  String get errorInvalidJuminzei;

  /// No description provided for @preparing.
  ///
  /// In ja, this message translates to:
  /// **'準備中'**
  String get preparing;

  /// No description provided for @visaSelectVisa.
  ///
  /// In ja, this message translates to:
  /// **'在留資格を選ぶ'**
  String get visaSelectVisa;

  /// No description provided for @visaSearchHint.
  ///
  /// In ja, this message translates to:
  /// **'在留資格名で検索'**
  String get visaSearchHint;

  /// No description provided for @visaNoResults.
  ///
  /// In ja, this message translates to:
  /// **'該当する在留資格が見つかりません'**
  String get visaNoResults;

  /// No description provided for @visaCategoryWork.
  ///
  /// In ja, this message translates to:
  /// **'就労系'**
  String get visaCategoryWork;

  /// No description provided for @visaCategoryStatus.
  ///
  /// In ja, this message translates to:
  /// **'身分系'**
  String get visaCategoryStatus;

  /// No description provided for @visaCategoryActivity.
  ///
  /// In ja, this message translates to:
  /// **'活動系'**
  String get visaCategoryActivity;

  /// No description provided for @visaWorkAllowed.
  ///
  /// In ja, this message translates to:
  /// **'就労可'**
  String get visaWorkAllowed;

  /// No description provided for @visaWorkNotAllowed.
  ///
  /// In ja, this message translates to:
  /// **'就労不可'**
  String get visaWorkNotAllowed;

  /// No description provided for @visaDetailTitle.
  ///
  /// In ja, this message translates to:
  /// **'在留資格の詳細'**
  String get visaDetailTitle;

  /// No description provided for @visaNotFound.
  ///
  /// In ja, this message translates to:
  /// **'在留資格が見つかりません'**
  String get visaNotFound;

  /// No description provided for @visaCanDoTitle.
  ///
  /// In ja, this message translates to:
  /// **'できること・できないこと'**
  String get visaCanDoTitle;

  /// No description provided for @visaWorkStatus.
  ///
  /// In ja, this message translates to:
  /// **'就労可否'**
  String get visaWorkStatus;

  /// No description provided for @visaSideJobTitle.
  ///
  /// In ja, this message translates to:
  /// **'副業・アルバイト'**
  String get visaSideJobTitle;

  /// No description provided for @visaSideJobAllowed.
  ///
  /// In ja, this message translates to:
  /// **'可'**
  String get visaSideJobAllowed;

  /// No description provided for @visaSideJobNotAllowed.
  ///
  /// In ja, this message translates to:
  /// **'不可'**
  String get visaSideJobNotAllowed;

  /// No description provided for @visaSideJobPermissionRequired.
  ///
  /// In ja, this message translates to:
  /// **'要許可'**
  String get visaSideJobPermissionRequired;

  /// No description provided for @visaSideJobPermissionNote.
  ///
  /// In ja, this message translates to:
  /// **'資格外活動許可の取得が必要です'**
  String get visaSideJobPermissionNote;

  /// No description provided for @visaDurationTitle.
  ///
  /// In ja, this message translates to:
  /// **'在留期間の種類'**
  String get visaDurationTitle;

  /// No description provided for @visaFaqTitle.
  ///
  /// In ja, this message translates to:
  /// **'よくある質問'**
  String get visaFaqTitle;

  /// No description provided for @visaRequiredDocsTitle.
  ///
  /// In ja, this message translates to:
  /// **'必要書類'**
  String get visaRequiredDocsTitle;

  /// No description provided for @visaDocsRenewalTab.
  ///
  /// In ja, this message translates to:
  /// **'更新用'**
  String get visaDocsRenewalTab;

  /// No description provided for @visaDocsChangeTab.
  ///
  /// In ja, this message translates to:
  /// **'変更用'**
  String get visaDocsChangeTab;

  /// No description provided for @visaDocsChangeNotApplicable.
  ///
  /// In ja, this message translates to:
  /// **'変更用書類は対象外です'**
  String get visaDocsChangeNotApplicable;

  /// No description provided for @visaRegisterExpiration.
  ///
  /// In ja, this message translates to:
  /// **'在留期限を登録する'**
  String get visaRegisterExpiration;

  /// No description provided for @visaClientCardTitle.
  ///
  /// In ja, this message translates to:
  /// **'ビザ更新のご相談'**
  String get visaClientCardTitle;

  /// No description provided for @visaClientCardDesc.
  ///
  /// In ja, this message translates to:
  /// **'行政書士が在留資格の更新・変更手続きをサポートします'**
  String get visaClientCardDesc;

  /// No description provided for @visaReminderTitle.
  ///
  /// In ja, this message translates to:
  /// **'在留期限の登録'**
  String get visaReminderTitle;

  /// No description provided for @visaExpirationDate.
  ///
  /// In ja, this message translates to:
  /// **'在留期限'**
  String get visaExpirationDate;

  /// No description provided for @visaSelectDate.
  ///
  /// In ja, this message translates to:
  /// **'日付を選択してください'**
  String get visaSelectDate;

  /// No description provided for @visaNotificationTiming.
  ///
  /// In ja, this message translates to:
  /// **'通知タイミング'**
  String get visaNotificationTiming;

  /// No description provided for @visaNotifyOneMonth.
  ///
  /// In ja, this message translates to:
  /// **'1ヶ月前'**
  String get visaNotifyOneMonth;

  /// No description provided for @visaNotifyTwoWeeks.
  ///
  /// In ja, this message translates to:
  /// **'2週間前'**
  String get visaNotifyTwoWeeks;

  /// No description provided for @visaNotifyThreeDays.
  ///
  /// In ja, this message translates to:
  /// **'3日前'**
  String get visaNotifyThreeDays;

  /// No description provided for @visaSave.
  ///
  /// In ja, this message translates to:
  /// **'保存'**
  String get visaSave;

  /// No description provided for @visaSavedSuccess.
  ///
  /// In ja, this message translates to:
  /// **'在留期限を保存しました'**
  String get visaSavedSuccess;

  /// No description provided for @visaRegisteredSection.
  ///
  /// In ja, this message translates to:
  /// **'登録済みの在留期限'**
  String get visaRegisteredSection;

  /// No description provided for @visaNextNotification.
  ///
  /// In ja, this message translates to:
  /// **'次回通知予定'**
  String get visaNextNotification;

  /// No description provided for @visaErrorNoDate.
  ///
  /// In ja, this message translates to:
  /// **'在留期限を選択してください'**
  String get visaErrorNoDate;

  /// No description provided for @visaErrorNoNotification.
  ///
  /// In ja, this message translates to:
  /// **'通知タイミングを1つ以上選択してください'**
  String get visaErrorNoNotification;

  /// No description provided for @visaTableItem.
  ///
  /// In ja, this message translates to:
  /// **'項目'**
  String get visaTableItem;

  /// No description provided for @visaTableContent.
  ///
  /// In ja, this message translates to:
  /// **'内容'**
  String get visaTableContent;

  /// No description provided for @hospitalNearby.
  ///
  /// In ja, this message translates to:
  /// **'近くの病院を探す'**
  String get hospitalNearby;

  /// No description provided for @hospitalAll.
  ///
  /// In ja, this message translates to:
  /// **'すべて'**
  String get hospitalAll;

  /// No description provided for @hospitalGeneral.
  ///
  /// In ja, this message translates to:
  /// **'内科'**
  String get hospitalGeneral;

  /// No description provided for @hospitalDental.
  ///
  /// In ja, this message translates to:
  /// **'歯科'**
  String get hospitalDental;

  /// No description provided for @hospitalPediatric.
  ///
  /// In ja, this message translates to:
  /// **'小児科'**
  String get hospitalPediatric;

  /// No description provided for @hospitalGynecology.
  ///
  /// In ja, this message translates to:
  /// **'産婦人科'**
  String get hospitalGynecology;

  /// No description provided for @hospitalMental.
  ///
  /// In ja, this message translates to:
  /// **'精神科'**
  String get hospitalMental;

  /// No description provided for @hospitalMultilingual.
  ///
  /// In ja, this message translates to:
  /// **'多言語'**
  String get hospitalMultilingual;

  /// No description provided for @hospitalOpen.
  ///
  /// In ja, this message translates to:
  /// **'営業中'**
  String get hospitalOpen;

  /// No description provided for @hospitalClosed.
  ///
  /// In ja, this message translates to:
  /// **'休業中'**
  String get hospitalClosed;

  /// No description provided for @hospitalCall.
  ///
  /// In ja, this message translates to:
  /// **'電話する'**
  String get hospitalCall;

  /// No description provided for @hospitalMap.
  ///
  /// In ja, this message translates to:
  /// **'地図で見る'**
  String get hospitalMap;

  /// No description provided for @hospitalEmergency.
  ///
  /// In ja, this message translates to:
  /// **'救急 119'**
  String get hospitalEmergency;

  /// No description provided for @hospitalLocationDenied.
  ///
  /// In ja, this message translates to:
  /// **'位置情報の使用を許可してください'**
  String get hospitalLocationDenied;

  /// No description provided for @hospitalLocationDeniedDesc.
  ///
  /// In ja, this message translates to:
  /// **'近くの病院を検索するには、端末の設定から位置情報へのアクセスを許可してください。'**
  String get hospitalLocationDeniedDesc;

  /// No description provided for @hospitalOpenSettings.
  ///
  /// In ja, this message translates to:
  /// **'設定を開く'**
  String get hospitalOpenSettings;

  /// No description provided for @hospitalDisclaimer.
  ///
  /// In ja, this message translates to:
  /// **'病院の情報はGoogle Mapsのデータを使用しています。実際の診療時間・休診日は病院に直接お問い合わせください。'**
  String get hospitalDisclaimer;

  /// No description provided for @hospitalCount.
  ///
  /// In ja, this message translates to:
  /// **'{count}件'**
  String hospitalCount(int count);

  /// No description provided for @hospitalNoResults.
  ///
  /// In ja, this message translates to:
  /// **'この範囲に病院が見つかりませんでした'**
  String get hospitalNoResults;

  /// No description provided for @hospitalEmergencyConfirmTitle.
  ///
  /// In ja, this message translates to:
  /// **'救急に電話しますか？'**
  String get hospitalEmergencyConfirmTitle;

  /// No description provided for @hospitalEmergencyConfirmBody.
  ///
  /// In ja, this message translates to:
  /// **'119番に電話します。'**
  String get hospitalEmergencyConfirmBody;

  /// No description provided for @hospitalRadiusKm.
  ///
  /// In ja, this message translates to:
  /// **'{km}km以内'**
  String hospitalRadiusKm(int km);

  /// No description provided for @hospitalCurrentlyOpen.
  ///
  /// In ja, this message translates to:
  /// **'現在営業中'**
  String get hospitalCurrentlyOpen;

  /// No description provided for @hospitalCurrentlyClosed.
  ///
  /// In ja, this message translates to:
  /// **'現在休業中'**
  String get hospitalCurrentlyClosed;

  /// No description provided for @hospitalDistanceFromHere.
  ///
  /// In ja, this message translates to:
  /// **'現在地から{distance}km'**
  String hospitalDistanceFromHere(String distance);

  /// No description provided for @cancel.
  ///
  /// In ja, this message translates to:
  /// **'キャンセル'**
  String get cancel;

  /// No description provided for @currencyRate.
  ///
  /// In ja, this message translates to:
  /// **'1円 = {rate} {code}'**
  String currencyRate(String rate, String code);

  /// No description provided for @currencyConverted.
  ///
  /// In ja, this message translates to:
  /// **'約 {amount} {symbol}'**
  String currencyConverted(String amount, String symbol);

  /// No description provided for @currencyLoading.
  ///
  /// In ja, this message translates to:
  /// **'レート取得中...'**
  String get currencyLoading;

  /// No description provided for @currencyUnavailable.
  ///
  /// In ja, this message translates to:
  /// **'レート取得失敗'**
  String get currencyUnavailable;

  /// No description provided for @deductionTotal.
  ///
  /// In ja, this message translates to:
  /// **'控除合計'**
  String get deductionTotal;

  /// No description provided for @deductionTotalConverted.
  ///
  /// In ja, this message translates to:
  /// **'約 {amount} {symbol}'**
  String deductionTotalConverted(String amount, String symbol);

  /// No description provided for @houseSim.
  ///
  /// In ja, this message translates to:
  /// **'家を買う'**
  String get houseSim;

  /// No description provided for @houseSimSub.
  ///
  /// In ja, this message translates to:
  /// **'初期費用・ローンを計算'**
  String get houseSimSub;

  /// No description provided for @initialCost.
  ///
  /// In ja, this message translates to:
  /// **'初期費用'**
  String get initialCost;

  /// No description provided for @loanCalc.
  ///
  /// In ja, this message translates to:
  /// **'ローン計算'**
  String get loanCalc;

  /// No description provided for @annualTax.
  ///
  /// In ja, this message translates to:
  /// **'年間税金'**
  String get annualTax;

  /// No description provided for @propertyPrice.
  ///
  /// In ja, this message translates to:
  /// **'物件価格'**
  String get propertyPrice;

  /// No description provided for @propertyType.
  ///
  /// In ja, this message translates to:
  /// **'物件の種類'**
  String get propertyType;

  /// No description provided for @newMansion.
  ///
  /// In ja, this message translates to:
  /// **'新築マンション'**
  String get newMansion;

  /// No description provided for @usedMansion.
  ///
  /// In ja, this message translates to:
  /// **'中古マンション'**
  String get usedMansion;

  /// No description provided for @newHouse.
  ///
  /// In ja, this message translates to:
  /// **'新築一戸建て'**
  String get newHouse;

  /// No description provided for @usedHouse.
  ///
  /// In ja, this message translates to:
  /// **'中古一戸建て'**
  String get usedHouse;

  /// No description provided for @brokerageFee.
  ///
  /// In ja, this message translates to:
  /// **'仲介手数料'**
  String get brokerageFee;

  /// No description provided for @registrationTax.
  ///
  /// In ja, this message translates to:
  /// **'登記費用（登録免許税）'**
  String get registrationTax;

  /// No description provided for @stampTax.
  ///
  /// In ja, this message translates to:
  /// **'印紙税'**
  String get stampTax;

  /// No description provided for @fireInsurance.
  ///
  /// In ja, this message translates to:
  /// **'火災保険（10年）'**
  String get fireInsurance;

  /// No description provided for @otherCosts.
  ///
  /// In ja, this message translates to:
  /// **'その他諸費用'**
  String get otherCosts;

  /// No description provided for @miscTotal.
  ///
  /// In ja, this message translates to:
  /// **'諸費用 合計'**
  String get miscTotal;

  /// No description provided for @grandTotal.
  ///
  /// In ja, this message translates to:
  /// **'物件価格 + 諸費用'**
  String get grandTotal;

  /// No description provided for @loanAmount.
  ///
  /// In ja, this message translates to:
  /// **'借入額'**
  String get loanAmount;

  /// No description provided for @annualRate.
  ///
  /// In ja, this message translates to:
  /// **'金利（年）'**
  String get annualRate;

  /// No description provided for @loanYears.
  ///
  /// In ja, this message translates to:
  /// **'返済期間'**
  String get loanYears;

  /// No description provided for @monthlyPayment.
  ///
  /// In ja, this message translates to:
  /// **'毎月の返済額'**
  String get monthlyPayment;

  /// No description provided for @totalPayment.
  ///
  /// In ja, this message translates to:
  /// **'総返済額'**
  String get totalPayment;

  /// No description provided for @totalInterest.
  ///
  /// In ja, this message translates to:
  /// **'うち利息'**
  String get totalInterest;

  /// No description provided for @loanEligibility.
  ///
  /// In ja, this message translates to:
  /// **'外国人ローン審査チェック'**
  String get loanEligibility;

  /// No description provided for @fixedAssetTax.
  ///
  /// In ja, this message translates to:
  /// **'固定資産税'**
  String get fixedAssetTax;

  /// No description provided for @cityPlanningTax.
  ///
  /// In ja, this message translates to:
  /// **'都市計画税'**
  String get cityPlanningTax;

  /// No description provided for @annualTaxTotal.
  ///
  /// In ja, this message translates to:
  /// **'年間税金合計'**
  String get annualTaxTotal;

  /// No description provided for @perMonth.
  ///
  /// In ja, this message translates to:
  /// **'月割り換算'**
  String get perMonth;

  /// No description provided for @variableRate.
  ///
  /// In ja, this message translates to:
  /// **'変動金利'**
  String get variableRate;

  /// No description provided for @fixedRate.
  ///
  /// In ja, this message translates to:
  /// **'固定金利'**
  String get fixedRate;

  /// No description provided for @permanentResidency.
  ///
  /// In ja, this message translates to:
  /// **'永住権'**
  String get permanentResidency;

  /// No description provided for @yearsEmployed.
  ///
  /// In ja, this message translates to:
  /// **'勤続年数'**
  String get yearsEmployed;

  /// No description provided for @residenceStatusLabel.
  ///
  /// In ja, this message translates to:
  /// **'在留資格'**
  String get residenceStatusLabel;

  /// No description provided for @yearUnit.
  ///
  /// In ja, this message translates to:
  /// **'年'**
  String get yearUnit;

  /// No description provided for @approxLabel.
  ///
  /// In ja, this message translates to:
  /// **'約'**
  String get approxLabel;

  /// No description provided for @loanEligibilityPermanentGood.
  ///
  /// In ja, this message translates to:
  /// **'審査で有利になります'**
  String get loanEligibilityPermanentGood;

  /// No description provided for @loanEligibilityPermanentCaution.
  ///
  /// In ja, this message translates to:
  /// **'永住権なしでも借りられますが、銀行が限られます'**
  String get loanEligibilityPermanentCaution;

  /// No description provided for @loanEligibilityEmployedGood.
  ///
  /// In ja, this message translates to:
  /// **'3年以上：多くの銀行で審査対象'**
  String get loanEligibilityEmployedGood;

  /// No description provided for @loanEligibilityEmployedCaution.
  ///
  /// In ja, this message translates to:
  /// **'3年未満：審査が厳しい場合があります'**
  String get loanEligibilityEmployedCaution;

  /// No description provided for @loanEligibilityStatusGood.
  ///
  /// In ja, this message translates to:
  /// **'ローンを組みやすい在留資格です'**
  String get loanEligibilityStatusGood;

  /// No description provided for @loanEligibilityStatusCaution.
  ///
  /// In ja, this message translates to:
  /// **'在留期限がローン審査に影響することがあります'**
  String get loanEligibilityStatusCaution;

  /// No description provided for @loanEligibilityAgeGood.
  ///
  /// In ja, this message translates to:
  /// **'一般的な年齢範囲です'**
  String get loanEligibilityAgeGood;

  /// No description provided for @loanEligibilityAgeCaution.
  ///
  /// In ja, this message translates to:
  /// **'年齢によって審査条件が変わる場合があります'**
  String get loanEligibilityAgeCaution;

  /// No description provided for @loanEligibilityDisclaimer.
  ///
  /// In ja, this message translates to:
  /// **'このチェックは参考情報です。実際の審査結果を保証しません。'**
  String get loanEligibilityDisclaimer;

  /// No description provided for @houseSimCostDisclaimer.
  ///
  /// In ja, this message translates to:
  /// **'仲介手数料は法律で上限が定められています。実際には値引き交渉できる場合もあります。'**
  String get houseSimCostDisclaimer;

  /// No description provided for @houseSimTaxDisclaimer.
  ///
  /// In ja, this message translates to:
  /// **'固定資産税評価額は市区町村が決定するため、あくまで目安です。'**
  String get houseSimTaxDisclaimer;

  /// No description provided for @loanStatusPermanent.
  ///
  /// In ja, this message translates to:
  /// **'永住者'**
  String get loanStatusPermanent;

  /// No description provided for @loanStatusSpouse.
  ///
  /// In ja, this message translates to:
  /// **'日本人の配偶者等'**
  String get loanStatusSpouse;

  /// No description provided for @loanStatusLongTerm.
  ///
  /// In ja, this message translates to:
  /// **'定住者'**
  String get loanStatusLongTerm;

  /// No description provided for @loanStatusWork.
  ///
  /// In ja, this message translates to:
  /// **'就労ビザ'**
  String get loanStatusWork;

  /// No description provided for @loanStatusOther.
  ///
  /// In ja, this message translates to:
  /// **'その他'**
  String get loanStatusOther;

  /// No description provided for @carSim.
  ///
  /// In ja, this message translates to:
  /// **'車を買う'**
  String get carSim;

  /// No description provided for @carSimSub.
  ///
  /// In ja, this message translates to:
  /// **'購入費用・維持費を計算'**
  String get carSimSub;

  /// No description provided for @carPurchase.
  ///
  /// In ja, this message translates to:
  /// **'購入費用'**
  String get carPurchase;

  /// No description provided for @carMaintenance.
  ///
  /// In ja, this message translates to:
  /// **'年間維持費'**
  String get carMaintenance;

  /// No description provided for @licenseGuide.
  ///
  /// In ja, this message translates to:
  /// **'免許ガイド'**
  String get licenseGuide;

  /// No description provided for @carPrice.
  ///
  /// In ja, this message translates to:
  /// **'車両価格'**
  String get carPrice;

  /// No description provided for @displacement.
  ///
  /// In ja, this message translates to:
  /// **'排気量'**
  String get displacement;

  /// No description provided for @displacementKei.
  ///
  /// In ja, this message translates to:
  /// **'〜660cc（軽）'**
  String get displacementKei;

  /// No description provided for @displacementUnder1000.
  ///
  /// In ja, this message translates to:
  /// **'〜1,000cc'**
  String get displacementUnder1000;

  /// No description provided for @displacementUnder1500.
  ///
  /// In ja, this message translates to:
  /// **'〜1,500cc'**
  String get displacementUnder1500;

  /// No description provided for @displacementUnder2000.
  ///
  /// In ja, this message translates to:
  /// **'〜2,000cc'**
  String get displacementUnder2000;

  /// No description provided for @displacementOver2000.
  ///
  /// In ja, this message translates to:
  /// **'2,001cc〜'**
  String get displacementOver2000;

  /// No description provided for @newOrUsed.
  ///
  /// In ja, this message translates to:
  /// **'新車 / 中古'**
  String get newOrUsed;

  /// No description provided for @newCar.
  ///
  /// In ja, this message translates to:
  /// **'新車'**
  String get newCar;

  /// No description provided for @usedCar.
  ///
  /// In ja, this message translates to:
  /// **'中古車'**
  String get usedCar;

  /// No description provided for @consumptionTax.
  ///
  /// In ja, this message translates to:
  /// **'消費税（10%）'**
  String get consumptionTax;

  /// No description provided for @automobileTax.
  ///
  /// In ja, this message translates to:
  /// **'自動車税（初年度）'**
  String get automobileTax;

  /// No description provided for @automobileTaxAnnual.
  ///
  /// In ja, this message translates to:
  /// **'自動車税'**
  String get automobileTaxAnnual;

  /// No description provided for @weightTax.
  ///
  /// In ja, this message translates to:
  /// **'自動車重量税'**
  String get weightTax;

  /// No description provided for @compulsoryInsurance.
  ///
  /// In ja, this message translates to:
  /// **'自賠責保険'**
  String get compulsoryInsurance;

  /// No description provided for @dealerFees.
  ///
  /// In ja, this message translates to:
  /// **'登録・納車諸費用'**
  String get dealerFees;

  /// No description provided for @purchaseMiscTotal.
  ///
  /// In ja, this message translates to:
  /// **'諸費用 合計'**
  String get purchaseMiscTotal;

  /// No description provided for @purchaseGrandTotal.
  ///
  /// In ja, this message translates to:
  /// **'車両価格 + 諸費用'**
  String get purchaseGrandTotal;

  /// No description provided for @optionalInsurance.
  ///
  /// In ja, this message translates to:
  /// **'任意保険（月額）'**
  String get optionalInsurance;

  /// No description provided for @optionalInsuranceAnnual.
  ///
  /// In ja, this message translates to:
  /// **'任意保険'**
  String get optionalInsuranceAnnual;

  /// No description provided for @monthlyKm.
  ///
  /// In ja, this message translates to:
  /// **'月間走行距離'**
  String get monthlyKm;

  /// No description provided for @fuelEfficiency.
  ///
  /// In ja, this message translates to:
  /// **'燃費'**
  String get fuelEfficiency;

  /// No description provided for @gasolinePrice.
  ///
  /// In ja, this message translates to:
  /// **'ガソリン単価'**
  String get gasolinePrice;

  /// No description provided for @inspectionFee.
  ///
  /// In ja, this message translates to:
  /// **'車検費用（年割り）'**
  String get inspectionFee;

  /// No description provided for @gasolineCost.
  ///
  /// In ja, this message translates to:
  /// **'ガソリン代'**
  String get gasolineCost;

  /// No description provided for @annualTotal.
  ///
  /// In ja, this message translates to:
  /// **'年間維持費 合計'**
  String get annualTotal;

  /// No description provided for @monthlyBreakdown.
  ///
  /// In ja, this message translates to:
  /// **'月割り換算'**
  String get monthlyBreakdown;

  /// No description provided for @parkingNote.
  ///
  /// In ja, this message translates to:
  /// **'※駐車場代は地域により大きく異なるため別途考慮してください'**
  String get parkingNote;

  /// No description provided for @yourCountry.
  ///
  /// In ja, this message translates to:
  /// **'あなたの母国'**
  String get yourCountry;

  /// No description provided for @licenseSteps.
  ///
  /// In ja, this message translates to:
  /// **'切り替え手順'**
  String get licenseSteps;

  /// No description provided for @licenseFee.
  ///
  /// In ja, this message translates to:
  /// **'費用目安'**
  String get licenseFee;

  /// No description provided for @licenseExamLang.
  ///
  /// In ja, this message translates to:
  /// **'試験で使える言語'**
  String get licenseExamLang;

  /// No description provided for @licenseTips.
  ///
  /// In ja, this message translates to:
  /// **'ポイント'**
  String get licenseTips;

  /// No description provided for @licenseDifficultyEasy.
  ///
  /// In ja, this message translates to:
  /// **'書き換えのみ'**
  String get licenseDifficultyEasy;

  /// No description provided for @licenseDifficultyMedium.
  ///
  /// In ja, this message translates to:
  /// **'試験一部免除'**
  String get licenseDifficultyMedium;

  /// No description provided for @licenseDifficultyHard.
  ///
  /// In ja, this message translates to:
  /// **'試験あり・難しい'**
  String get licenseDifficultyHard;

  /// No description provided for @licenseDisclaimer.
  ///
  /// In ja, this message translates to:
  /// **'免許切り替えの情報は都道府県や時期により変わる場合があります。最寄りの免許センターに要確認してください。'**
  String get licenseDisclaimer;

  /// No description provided for @carSimTaxDisclaimer.
  ///
  /// In ja, this message translates to:
  /// **'自動車税・重量税はエコカー減税の対象外として計算しています。実際にはエコカー減税で大幅減額になる場合があります。'**
  String get carSimTaxDisclaimer;

  /// No description provided for @carSimInsuranceDisclaimer.
  ///
  /// In ja, this message translates to:
  /// **'任意保険料は年齢・等級・車種により大きく異なります。表示は目安です。'**
  String get carSimInsuranceDisclaimer;

  /// No description provided for @countryMM.
  ///
  /// In ja, this message translates to:
  /// **'ミャンマー'**
  String get countryMM;

  /// No description provided for @countryVN.
  ///
  /// In ja, this message translates to:
  /// **'ベトナム'**
  String get countryVN;

  /// No description provided for @countryNP.
  ///
  /// In ja, this message translates to:
  /// **'ネパール'**
  String get countryNP;

  /// No description provided for @countryPH.
  ///
  /// In ja, this message translates to:
  /// **'フィリピン'**
  String get countryPH;

  /// No description provided for @countryID.
  ///
  /// In ja, this message translates to:
  /// **'インドネシア'**
  String get countryID;

  /// No description provided for @countryTH.
  ///
  /// In ja, this message translates to:
  /// **'タイ'**
  String get countryTH;

  /// No description provided for @countryCN.
  ///
  /// In ja, this message translates to:
  /// **'中国'**
  String get countryCN;

  /// No description provided for @countryKR.
  ///
  /// In ja, this message translates to:
  /// **'韓国'**
  String get countryKR;

  /// No description provided for @countryUS.
  ///
  /// In ja, this message translates to:
  /// **'アメリカ'**
  String get countryUS;

  /// No description provided for @countryOther.
  ///
  /// In ja, this message translates to:
  /// **'その他'**
  String get countryOther;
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
      <String>['en', 'ja', 'my', 'ne', 'vi'].contains(locale.languageCode);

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
    case 'ne':
      return AppLocalizationsNe();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
