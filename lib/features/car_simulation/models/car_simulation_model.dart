/// 車を買うシミュレーションの計算ロジック
class CarSimulationModel {
  /// 排気量カテゴリ
  static const String kei = 'kei';
  static const String under1000 = 'under1000';
  static const String under1500 = 'under1500';
  static const String under2000 = 'under2000';
  static const String over2000 = 'over2000';

  static const List<String> displacementOptions = [
    kei,
    under1000,
    under1500,
    under2000,
    over2000,
  ];

  /// 自動車税（年額）※排気量別
  static double automobileTax(String displacement) {
    switch (displacement) {
      case kei:
        return 10800;
      case under1000:
        return 25000;
      case under1500:
        return 30500;
      case under2000:
        return 36000;
      case over2000:
        return 43500;
      default:
        return 30500;
    }
  }

  /// 自動車重量税（新車3年分・車検時2年分）
  static double weightTax(String displacement, bool isNew) {
    final years = isNew ? 3 : 2;
    const yearlyTax = {
      kei: 0.0,
      under1000: 4100.0,
      under1500: 8200.0,
      under2000: 12300.0,
      over2000: 16400.0,
    };
    return (yearlyTax[displacement] ?? 8200) * years;
  }

  /// 自賠責保険（新車3年分 / 中古2年分）
  static double compulsoryInsurance(bool isNew) {
    return isNew ? 60180 : 27770;
  }

  /// 登録・納車諸費用
  static double dealerFees(bool isNew) {
    return isNew ? 150000 : 80000;
  }

  /// 消費税
  static double consumptionTax(double price) {
    return price * 0.1;
  }

  /// 購入時 総費用まとめ
  static Map<String, double> calcPurchaseCosts({
    required double price,
    required String displacement,
    required bool isNew,
  }) {
    final tax = consumptionTax(price);
    final autoTax = automobileTax(displacement);
    final weight = weightTax(displacement, isNew);
    final insurance = compulsoryInsurance(isNew);
    final dealer = dealerFees(isNew);
    final misc = tax + autoTax + weight + insurance + dealer;

    return {
      'consumptionTax': tax,
      'automobileTax': autoTax,
      'weightTax': weight,
      'insurance': insurance,
      'dealerFees': dealer,
      'miscTotal': misc,
      'grandTotal': price + misc,
    };
  }

  /// 年間維持費まとめ
  static Map<String, double> calcAnnualCosts({
    required String displacement,
    required double monthlyInsurance,
    required double monthlyKm,
    required double fuelEfficiency,
    required double gasolinePrice,
  }) {
    final autoTax = automobileTax(displacement);
    final inspection = displacement == kei ? 30000.0 : 50000.0;
    final insurance = monthlyInsurance * 12;
    final annualKm = monthlyKm * 12;
    final gasoline = (annualKm / fuelEfficiency) * gasolinePrice;
    final total = autoTax + inspection + insurance + gasoline;

    return {
      'autoTax': autoTax,
      'inspection': inspection,
      'insurance': insurance,
      'gasoline': gasoline,
      'total': total,
      'monthly': total / 12,
    };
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

  /// 万円表示（例：200万円）
  static String formatManYen(double amount) {
    return '${(amount / 10000).round()}万円';
  }
}

/// 免許切り替えガイドデータ
class LicenseGuide {
  static const List<String> countryCodes = [
    'MM', 'VN', 'NP', 'PH', 'ID', 'TH', 'CN', 'KR', 'US', 'OTHER',
  ];

  /// 国コードと言語コードからガイド情報を取得する
  static Map<String, dynamic> getGuide(String countryCode, String localeCode) {
    final isJa = localeCode == 'ja';
    switch (countryCode) {
      case 'MM':
        return _guide(
          difficulty: 'hard',
          method: 'exam',
          fee: '30,000〜50,000円',
          steps: isJa
              ? [
                  '現地免許証の翻訳文を取得（JAFまたは公認翻訳者）',
                  '住所地の運転免許センターへ持参',
                  '学科試験（○×式95問）を受験',
                  '合格後、技能試験（場内コース）を受験',
                  '合格後、視力検査・写真撮影',
                  '日本の運転免許証が交付',
                ]
              : [
                  'Obtain a translation of your home country license (JAF or certified translator)',
                  'Visit the local driver\'s license center',
                  'Take the written exam (95 true/false questions)',
                  'Take the practical driving test after passing written',
                  'Vision test and photo after passing practical',
                  'Receive your Japanese driver\'s license',
                ],
          tips: isJa
              ? 'ミャンマーはジュネーブ条約未加盟のため試験が必要。学科試験は日本語・英語・中国語・ポルトガル語から選択可能。'
              : 'Myanmar is not a Geneva Convention member; exams are required. Written test available in Japanese, English, Chinese, and Portuguese.',
          examLanguages: isJa ? ['日本語', '英語'] : ['Japanese', 'English'],
        );

      case 'VN':
        return _guide(
          difficulty: 'hard',
          method: 'exam',
          fee: '30,000〜50,000円',
          steps: isJa
              ? [
                  '現地免許証の翻訳文を取得',
                  '運転免許センターで書類確認',
                  '学科試験を受験',
                  '技能試験を受験',
                  '免許証交付',
                ]
              : [
                  'Obtain a translation of your home country license',
                  'Document verification at the license center',
                  'Take the written exam',
                  'Take the practical driving test',
                  'Receive your license',
                ],
          tips: isJa
              ? 'ベトナムもジュネーブ条約未加盟のため試験が必要。'
              : 'Vietnam is not a Geneva Convention member; exams are required.',
          examLanguages: isJa ? ['日本語', '英語', 'ベトナム語'] : ['Japanese', 'English', 'Vietnamese'],
        );

      case 'PH':
        return _guide(
          difficulty: 'medium',
          method: 'written_only',
          fee: '10,000〜20,000円',
          steps: isJa
              ? [
                  '現地免許証の翻訳文を取得（JAF推奨）',
                  '運転免許センターで書類確認・視力検査',
                  '学科試験のみ受験（技能試験は免除）',
                  '免許証交付',
                ]
              : [
                  'Obtain a translation of your license (JAF recommended)',
                  'Document check and vision test at license center',
                  'Written exam only (practical test waived)',
                  'Receive your license',
                ],
          tips: isJa
              ? 'フィリピンはジュネーブ条約加盟国のため技能試験が免除される場合あり。都道府県により扱いが異なる場合がある。'
              : 'Philippines is a Geneva Convention member; practical test may be waived. Rules vary by prefecture.',
          examLanguages: isJa ? ['日本語', '英語'] : ['Japanese', 'English'],
        );

      case 'KR':
      case 'US':
        return _guide(
          difficulty: 'easy',
          method: 'swap',
          fee: '5,000〜10,000円',
          steps: isJa
              ? [
                  '現地免許証・翻訳文・在留カード・写真を持参',
                  '運転免許センターで書類確認・視力検査',
                  '試験なしで日本免許証に切り替え',
                ]
              : [
                  'Bring home license, translation, residence card, and photo',
                  'Document check and vision test at license center',
                  'Switch to Japanese license without exams',
                ],
          tips: isJa
              ? '日韓・日米は相互主義協定があるため試験不要。手続きのみで切り替え可能。'
              : 'Japan-Korea and Japan-US reciprocal agreements allow switching without exams.',
          examLanguages: <String>[],
        );

      default:
        return _guide(
          difficulty: 'hard',
          method: 'exam',
          fee: '30,000〜50,000円',
          steps: isJa
              ? [
                  '現地免許証の翻訳文を取得',
                  '運転免許センターで書類確認',
                  '国によって学科・技能試験の要否が異なる',
                  '詳細は最寄りの運転免許センターへ確認',
                ]
              : [
                  'Obtain a translation of your home country license',
                  'Document verification at the license center',
                  'Written/practical exam requirements vary by country',
                  'Contact your nearest license center for details',
                ],
          tips: isJa
              ? '国ごとに手続きが大きく異なります。必ず事前に都道府県の運転免許センターに確認してください。'
              : 'Procedures vary greatly by country. Always confirm with your local license center in advance.',
          examLanguages: isJa ? ['日本語', '英語'] : ['Japanese', 'English'],
        );
    }
  }

  static Map<String, dynamic> _guide({
    required String difficulty,
    required String method,
    required String fee,
    required List<String> steps,
    required String tips,
    required List<String> examLanguages,
  }) {
    return {
      'difficulty': difficulty,
      'method': method,
      'fee': fee,
      'steps': steps,
      'tips': tips,
      'examLanguages': examLanguages,
    };
  }
}
