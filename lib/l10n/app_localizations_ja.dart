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
  String get whatWouldYouLikeToDo => '何をしますか？';

  @override
  String get home => 'ホーム';

  @override
  String get visaChecker => 'ビザチェッカー';

  @override
  String get visaCheckerDesc => '在留資格を確認する';

  @override
  String get hospitalGuide => '病院ガイド';

  @override
  String get hospitalGuideDesc => '近くの病院を探す';

  @override
  String get salaryCalculator => '給料・税金計算';

  @override
  String get salaryCalculatorDesc => '手取りを計算する';

  @override
  String get calculate => '計算する';

  @override
  String get result => '計算結果';

  @override
  String get calculateTakeHome => '手取りを計算する';

  @override
  String get calculateFromJuminzei => '住民税から年収を逆算';

  @override
  String get tabTakeHome => '手取り計算';

  @override
  String get tabJuminzei => '住民税逆算';

  @override
  String get salaryType => '給与形態';

  @override
  String get salaryTypeMonthly => '月給';

  @override
  String get salaryTypeHourly => '時給';

  @override
  String get salaryTypeDaily => '日給';

  @override
  String get salaryTypeAnnual => '年俸';

  @override
  String get monthlyIncome => '月収（交通費除く）';

  @override
  String get commuteAllowance => '交通費（非課税分）';

  @override
  String get dependents => '扶養家族の人数';

  @override
  String get age => '年齢';

  @override
  String get monthlyJuminzei => '毎月の住民税額';

  @override
  String get prefecture => '居住している都道府県';

  @override
  String get juminzeiNote => '給与明細の「住民税」欄に記載されている金額を入力してください。前年の年収を推定します。';

  @override
  String get calculateAnnualIncome => '年収を逆算する';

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
  String get careInsurance => '介護保険';

  @override
  String get incomeTax => '所得税';

  @override
  String get residentTax => '住民税（目安）';

  @override
  String get consultTaxAccountant => '税理士に相談する';

  @override
  String get disclaimer => 'この計算結果はあくまで目安です。正確な情報は税理士にご相談ください。';

  @override
  String get estimatedAnnualIncome => '推定年収（前年）';

  @override
  String get estimatedMonthlyIncome => '推定月収';

  @override
  String get annualJuminzeiTotal => '年間住民税合計';

  @override
  String get shotokuwari => '所得割（税率10%）';

  @override
  String get kintouwari => '均等割（固定）';

  @override
  String get taxableIncome => '課税所得（推定）';

  @override
  String get salaryDeduction => '給与所得控除（推定）';

  @override
  String get juminzeiDisclaimer => 'この結果はあくまで目安です。実際の年収は控除内容により異なります。';

  @override
  String get errorInvalidSalary => '給与額を正しく入力してください';

  @override
  String get errorInvalidAge => '年齢は15〜80の範囲で入力してください';

  @override
  String get errorInvalidDependents => '扶養人数は0〜10人の範囲で入力してください';

  @override
  String get errorInvalidJuminzei => '住民税額を正しく入力してください';

  @override
  String get preparing => '準備中';

  @override
  String get visaSelectVisa => '在留資格を選ぶ';

  @override
  String get visaSearchHint => '在留資格名で検索';

  @override
  String get visaNoResults => '該当する在留資格が見つかりません';

  @override
  String get visaCategoryWork => '就労系';

  @override
  String get visaCategoryStatus => '身分系';

  @override
  String get visaCategoryActivity => '活動系';

  @override
  String get visaWorkAllowed => '就労可';

  @override
  String get visaWorkNotAllowed => '就労不可';

  @override
  String get visaDetailTitle => '在留資格の詳細';

  @override
  String get visaNotFound => '在留資格が見つかりません';

  @override
  String get visaCanDoTitle => 'できること・できないこと';

  @override
  String get visaWorkStatus => '就労可否';

  @override
  String get visaSideJobTitle => '副業・アルバイト';

  @override
  String get visaSideJobAllowed => '可';

  @override
  String get visaSideJobNotAllowed => '不可';

  @override
  String get visaSideJobPermissionRequired => '要許可';

  @override
  String get visaSideJobPermissionNote => '資格外活動許可の取得が必要です';

  @override
  String get visaDurationTitle => '在留期間の種類';

  @override
  String get visaFaqTitle => 'よくある質問';

  @override
  String get visaRequiredDocsTitle => '必要書類';

  @override
  String get visaDocsRenewalTab => '更新用';

  @override
  String get visaDocsChangeTab => '変更用';

  @override
  String get visaDocsChangeNotApplicable => '変更用書類は対象外です';

  @override
  String get visaRegisterExpiration => '在留期限を登録する';

  @override
  String get visaClientCardTitle => 'ビザ更新のご相談';

  @override
  String get visaClientCardDesc => '行政書士が在留資格の更新・変更手続きをサポートします';

  @override
  String get visaReminderTitle => '在留期限の登録';

  @override
  String get visaExpirationDate => '在留期限';

  @override
  String get visaSelectDate => '日付を選択してください';

  @override
  String get visaNotificationTiming => '通知タイミング';

  @override
  String get visaNotifyOneMonth => '1ヶ月前';

  @override
  String get visaNotifyTwoWeeks => '2週間前';

  @override
  String get visaNotifyThreeDays => '3日前';

  @override
  String get visaSave => '保存';

  @override
  String get visaSavedSuccess => '在留期限を保存しました';

  @override
  String get visaRegisteredSection => '登録済みの在留期限';

  @override
  String get visaNextNotification => '次回通知予定';

  @override
  String get visaErrorNoDate => '在留期限を選択してください';

  @override
  String get visaErrorNoNotification => '通知タイミングを1つ以上選択してください';

  @override
  String get visaTableItem => '項目';

  @override
  String get visaTableContent => '内容';

  @override
  String get hospitalNearby => '近くの病院を探す';

  @override
  String get hospitalAll => 'すべて';

  @override
  String get hospitalGeneral => '内科';

  @override
  String get hospitalDental => '歯科';

  @override
  String get hospitalPediatric => '小児科';

  @override
  String get hospitalGynecology => '産婦人科';

  @override
  String get hospitalMental => '精神科';

  @override
  String get hospitalMultilingual => '多言語';

  @override
  String get hospitalOpen => '営業中';

  @override
  String get hospitalClosed => '休業中';

  @override
  String get hospitalCall => '電話する';

  @override
  String get hospitalMap => '地図で見る';

  @override
  String get hospitalEmergency => '救急 119';

  @override
  String get hospitalLocationDenied => '位置情報の使用を許可してください';

  @override
  String get hospitalLocationDeniedDesc =>
      '近くの病院を検索するには、端末の設定から位置情報へのアクセスを許可してください。';

  @override
  String get hospitalOpenSettings => '設定を開く';

  @override
  String get hospitalDisclaimer =>
      '病院の情報はGoogle Mapsのデータを使用しています。実際の診療時間・休診日は病院に直接お問い合わせください。';

  @override
  String hospitalCount(int count) {
    return '$count件';
  }

  @override
  String get hospitalNoResults => 'この範囲に病院が見つかりませんでした';

  @override
  String get hospitalEmergencyConfirmTitle => '救急に電話しますか？';

  @override
  String get hospitalEmergencyConfirmBody => '119番に電話します。';

  @override
  String hospitalRadiusKm(int km) {
    return '${km}km以内';
  }

  @override
  String get hospitalCurrentlyOpen => '現在営業中';

  @override
  String get hospitalCurrentlyClosed => '現在休業中';

  @override
  String hospitalDistanceFromHere(String distance) {
    return '現在地から${distance}km';
  }

  @override
  String get cancel => 'キャンセル';

  @override
  String currencyRate(String rate, String code) {
    return '1円 = $rate $code';
  }

  @override
  String currencyConverted(String amount, String symbol) {
    return '約 $amount $symbol';
  }

  @override
  String get currencyLoading => 'レート取得中...';

  @override
  String get currencyUnavailable => 'レート取得失敗';

  @override
  String get deductionTotal => '控除合計';

  @override
  String deductionTotalConverted(String amount, String symbol) {
    return '約 $amount $symbol';
  }

  @override
  String get houseSim => '家を買う';

  @override
  String get houseSimSub => '初期費用・ローンを計算';

  @override
  String get initialCost => '初期費用';

  @override
  String get loanCalc => 'ローン計算';

  @override
  String get annualTax => '年間税金';

  @override
  String get propertyPrice => '物件価格';

  @override
  String get propertyType => '物件の種類';

  @override
  String get newMansion => '新築マンション';

  @override
  String get usedMansion => '中古マンション';

  @override
  String get newHouse => '新築一戸建て';

  @override
  String get usedHouse => '中古一戸建て';

  @override
  String get brokerageFee => '仲介手数料';

  @override
  String get registrationTax => '登記費用（登録免許税）';

  @override
  String get stampTax => '印紙税';

  @override
  String get fireInsurance => '火災保険（10年）';

  @override
  String get otherCosts => 'その他諸費用';

  @override
  String get miscTotal => '諸費用 合計';

  @override
  String get grandTotal => '物件価格 + 諸費用';

  @override
  String get loanAmount => '借入額';

  @override
  String get annualRate => '金利（年）';

  @override
  String get loanYears => '返済期間';

  @override
  String get monthlyPayment => '毎月の返済額';

  @override
  String get totalPayment => '総返済額';

  @override
  String get totalInterest => 'うち利息';

  @override
  String get loanEligibility => '外国人ローン審査チェック';

  @override
  String get fixedAssetTax => '固定資産税';

  @override
  String get cityPlanningTax => '都市計画税';

  @override
  String get annualTaxTotal => '年間税金合計';

  @override
  String get perMonth => '月割り換算';

  @override
  String get variableRate => '変動金利';

  @override
  String get fixedRate => '固定金利';

  @override
  String get permanentResidency => '永住権';

  @override
  String get yearsEmployed => '勤続年数';

  @override
  String get residenceStatusLabel => '在留資格';

  @override
  String get yearUnit => '年';

  @override
  String get approxLabel => '約';

  @override
  String get loanEligibilityPermanentGood => '審査で有利になります';

  @override
  String get loanEligibilityPermanentCaution => '永住権なしでも借りられますが、銀行が限られます';

  @override
  String get loanEligibilityEmployedGood => '3年以上：多くの銀行で審査対象';

  @override
  String get loanEligibilityEmployedCaution => '3年未満：審査が厳しい場合があります';

  @override
  String get loanEligibilityStatusGood => 'ローンを組みやすい在留資格です';

  @override
  String get loanEligibilityStatusCaution => '在留期限がローン審査に影響することがあります';

  @override
  String get loanEligibilityAgeGood => '一般的な年齢範囲です';

  @override
  String get loanEligibilityAgeCaution => '年齢によって審査条件が変わる場合があります';

  @override
  String get loanEligibilityDisclaimer => 'このチェックは参考情報です。実際の審査結果を保証しません。';

  @override
  String get houseSimCostDisclaimer =>
      '仲介手数料は法律で上限が定められています。実際には値引き交渉できる場合もあります。';

  @override
  String get houseSimTaxDisclaimer => '固定資産税評価額は市区町村が決定するため、あくまで目安です。';

  @override
  String get loanStatusPermanent => '永住者';

  @override
  String get loanStatusSpouse => '日本人の配偶者等';

  @override
  String get loanStatusLongTerm => '定住者';

  @override
  String get loanStatusWork => '就労ビザ';

  @override
  String get loanStatusOther => 'その他';

  @override
  String get carSim => '車を買う';

  @override
  String get carSimSub => '購入費用・維持費を計算';

  @override
  String get carPurchase => '購入費用';

  @override
  String get carMaintenance => '年間維持費';

  @override
  String get licenseGuide => '免許ガイド';

  @override
  String get carPrice => '車両価格';

  @override
  String get displacement => '排気量';

  @override
  String get displacementKei => '〜660cc（軽）';

  @override
  String get displacementUnder1000 => '〜1,000cc';

  @override
  String get displacementUnder1500 => '〜1,500cc';

  @override
  String get displacementUnder2000 => '〜2,000cc';

  @override
  String get displacementOver2000 => '2,001cc〜';

  @override
  String get newOrUsed => '新車 / 中古';

  @override
  String get newCar => '新車';

  @override
  String get usedCar => '中古車';

  @override
  String get consumptionTax => '消費税（10%）';

  @override
  String get automobileTax => '自動車税（初年度）';

  @override
  String get automobileTaxAnnual => '自動車税';

  @override
  String get weightTax => '自動車重量税';

  @override
  String get compulsoryInsurance => '自賠責保険';

  @override
  String get dealerFees => '登録・納車諸費用';

  @override
  String get purchaseMiscTotal => '諸費用 合計';

  @override
  String get purchaseGrandTotal => '車両価格 + 諸費用';

  @override
  String get optionalInsurance => '任意保険（月額）';

  @override
  String get optionalInsuranceAnnual => '任意保険';

  @override
  String get monthlyKm => '月間走行距離';

  @override
  String get fuelEfficiency => '燃費';

  @override
  String get gasolinePrice => 'ガソリン単価';

  @override
  String get inspectionFee => '車検費用（年割り）';

  @override
  String get gasolineCost => 'ガソリン代';

  @override
  String get annualTotal => '年間維持費 合計';

  @override
  String get monthlyBreakdown => '月割り換算';

  @override
  String get parkingNote => '※駐車場代は地域により大きく異なるため別途考慮してください';

  @override
  String get yourCountry => 'あなたの母国';

  @override
  String get licenseSteps => '切り替え手順';

  @override
  String get licenseFee => '費用目安';

  @override
  String get licenseExamLang => '試験で使える言語';

  @override
  String get licenseTips => 'ポイント';

  @override
  String get licenseDifficultyEasy => '書き換えのみ';

  @override
  String get licenseDifficultyMedium => '試験一部免除';

  @override
  String get licenseDifficultyHard => '試験あり・難しい';

  @override
  String get licenseDisclaimer =>
      '免許切り替えの情報は都道府県や時期により変わる場合があります。最寄りの免許センターに要確認してください。';

  @override
  String get carSimTaxDisclaimer =>
      '自動車税・重量税はエコカー減税の対象外として計算しています。実際にはエコカー減税で大幅減額になる場合があります。';

  @override
  String get carSimInsuranceDisclaimer => '任意保険料は年齢・等級・車種により大きく異なります。表示は目安です。';

  @override
  String get countryMM => 'ミャンマー';

  @override
  String get countryVN => 'ベトナム';

  @override
  String get countryNP => 'ネパール';

  @override
  String get countryPH => 'フィリピン';

  @override
  String get countryID => 'インドネシア';

  @override
  String get countryTH => 'タイ';

  @override
  String get countryCN => '中国';

  @override
  String get countryKR => '韓国';

  @override
  String get countryUS => 'アメリカ';

  @override
  String get countryOther => 'その他';
}
