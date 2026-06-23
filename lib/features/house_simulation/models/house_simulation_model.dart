import 'dart:math';

/// 家を買うシミュレーションの計算ロジック
class HouseSimulationModel {
  /// 物件種別の定数
  static const String newMansion = 'new_mansion';
  static const String usedMansion = 'used_mansion';
  static const String newHouse = 'new_house';
  static const String usedHouse = 'used_house';

  /// 仲介手数料（新築マンションは0円、中古は物件価格×3%+6万円+消費税）
  static double brokerageFee(double price, String propertyType) {
    if (propertyType == newMansion) return 0;
    // 上限額計算（税込）
    return ((price * 0.03 + 60000) * 1.1).floorToDouble();
  }

  /// 登録免許税
  /// 土地：固定資産税評価額×0.15%（軽減）、建物：固定資産税評価額×0.3%（軽減）
  /// 簡易計算：物件価格×0.1%〜0.2% で近似
  static double registrationTax(double price, String propertyType) {
    if (propertyType == newMansion || propertyType == newHouse) {
      return (price * 0.001).floorToDouble(); // 新築軽減
    }
    return (price * 0.002).floorToDouble(); // 中古
  }

  /// 印紙税（売買契約書）
  static double stampTax(double price) {
    if (price < 10000000) return 5000; // 1000万未満
    if (price < 50000000) return 10000; // 5000万未満（軽減税率）
    if (price < 100000000) return 30000; // 1億未満
    return 60000;
  }

  /// 火災保険（10年一括の目安）
  static double fireInsurance(String propertyType) {
    if (propertyType.contains('mansion')) return 150000; // マンション
    return 300000; // 一戸建て
  }

  /// その他諸費用（司法書士報酬・融資手数料・管理費精算など）
  static double otherCosts(double price) {
    return (price * 0.005 + 100000).floorToDouble();
  }

  /// 合計諸費用
  static Map<String, double> calcInitialCosts(double price, String propertyType) {
    final brokerage = brokerageFee(price, propertyType);
    final registration = registrationTax(price, propertyType);
    final stamp = stampTax(price);
    final fire = fireInsurance(propertyType);
    final other = otherCosts(price);
    final total = brokerage + registration + stamp + fire + other;

    return {
      'brokerage': brokerage, // 仲介手数料
      'registration': registration, // 登録免許税
      'stamp': stamp, // 印紙税
      'fire': fire, // 火災保険
      'other': other, // その他
      'total': total, // 諸費用合計
      'grandTotal': price + total, // 物件価格＋諸費用
    };
  }

  /// 月々返済額（元利均等返済）
  static double monthlyPayment(double principal, double annualRate, int years) {
    if (annualRate == 0) return principal / (years * 12);
    final r = annualRate / 100 / 12; // 月利
    final n = years * 12; // 返済回数
    return principal * r * pow(1 + r, n) / (pow(1 + r, n) - 1);
  }

  /// 総返済額・利息
  static Map<String, double> calcLoan(double principal, double annualRate, int years) {
    final monthly = monthlyPayment(principal, annualRate, years);
    final totalPayment = monthly * years * 12;
    final totalInterest = totalPayment - principal;
    return {
      'monthly': monthly,
      'totalPayment': totalPayment,
      'totalInterest': totalInterest,
    };
  }

  /// 固定資産税の目安（固定資産税評価額 × 1.4%）
  /// 評価額 = 物件価格 × 係数 で近似
  static double fixedAssetTax(double price, String propertyType) {
    final assessmentRate = _assessmentRate(propertyType);
    return price * assessmentRate * 0.014;
  }

  /// 都市計画税（固定資産税評価額 × 0.3%）
  /// ※都市計画区域外は非課税
  static double cityPlanningTax(double price, String propertyType) {
    final assessmentRate = _assessmentRate(propertyType);
    return price * assessmentRate * 0.003;
  }

  /// 年間税金の合計
  static Map<String, double> calcAnnualTax(double price, String propertyType) {
    final fixed = fixedAssetTax(price, propertyType);
    final city = cityPlanningTax(price, propertyType);
    final total = fixed + city;
    return {
      'fixedAsset': fixed,
      'cityPlanning': city,
      'total': total,
      'perMonth': total / 12,
    };
  }

  /// 固定資産税評価額の近似係数
  static double _assessmentRate(String propertyType) {
    if (propertyType == newMansion) return 0.6;
    if (propertyType == usedMansion) return 0.5;
    return 0.7; // 一戸建て
  }

  /// 金額を「¥ 1,234,567」形式にフォーマットする
  static String formatYen(double amount) {
    final rounded = amount.round();
    final str = rounded.toString();
    final buffer = StringBuffer('¥ ');
    for (int i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) buffer.write(',');
      buffer.write(str[i]);
    }
    return buffer.toString();
  }

  /// 母国通貨換算用の3桁区切りフォーマット
  static String formatNumber(int number) {
    final str = number.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) buffer.write(',');
      buffer.write(str[i]);
    }
    return buffer.toString();
  }
}

/// 外国人向け住宅ローン審査ポイントの判定
class LoanEligibilityChecker {
  /// 審査ポイントをチェックして結果リストを返す
  static List<Map<String, dynamic>> check({
    required String residenceStatus, // 在留資格
    required bool hasPermanentResidency,
    required int yearsEmployed, // 勤続年数
    required int age,
  }) {
    final results = <Map<String, dynamic>>[];

    // 永住権チェック
    results.add({
      'labelKey': 'permanentResidency',
      'status': hasPermanentResidency ? 'good' : 'caution',
      'messageKey': hasPermanentResidency
          ? 'loanEligibilityPermanentGood'
          : 'loanEligibilityPermanentCaution',
    });

    // 勤続年数チェック
    results.add({
      'labelKey': 'yearsEmployed',
      'status': yearsEmployed >= 3 ? 'good' : 'caution',
      'messageKey': yearsEmployed >= 3
          ? 'loanEligibilityEmployedGood'
          : 'loanEligibilityEmployedCaution',
    });

    // 在留資格チェック
    final goodStatuses = ['permanent', 'spouse_of_japanese', 'long_term_resident'];
    final isGoodStatus = goodStatuses.contains(residenceStatus);
    results.add({
      'labelKey': 'residenceStatus',
      'status': isGoodStatus ? 'good' : 'caution',
      'messageKey': isGoodStatus
          ? 'loanEligibilityStatusGood'
          : 'loanEligibilityStatusCaution',
    });

    // 年齢チェック（参考）
    results.add({
      'labelKey': 'age',
      'status': age >= 20 && age <= 65 ? 'good' : 'caution',
      'messageKey': age >= 20 && age <= 65
          ? 'loanEligibilityAgeGood'
          : 'loanEligibilityAgeCaution',
    });

    return results;
  }
}
