/// 給料計算の入力データを表すクラス
class SalaryInput {
  final String salaryType; // '月給' / '時給' / '日給' / '年俸'
  final double monthlyAmount; // 月収（または時給・日給・年俸から変換した月収）
  final double commuteAllowance; // 交通費（非課税分）
  final int dependents; // 扶養家族の人数
  final int age; // 年齢

  SalaryInput({
    required this.salaryType,
    required this.monthlyAmount,
    required this.commuteAllowance,
    required this.dependents,
    required this.age,
  });
}

/// 給料計算の結果データを表すクラス
class SalaryResult {
  final double totalSalary; // 総支給額
  final double healthInsurance; // 健康保険
  final double pension; // 厚生年金
  final double employmentInsurance; // 雇用保険
  final double careInsurance; // 介護保険（40歳以上のみ）
  final double incomeTax; // 所得税
  final double residentTax; // 住民税（目安）
  final double takeHomePay; // 手取り

  SalaryResult({
    required this.totalSalary,
    required this.healthInsurance,
    required this.pension,
    required this.employmentInsurance,
    required this.careInsurance,
    required this.incomeTax,
    required this.residentTax,
    required this.takeHomePay,
  });
}

/// 住民税逆算の入力データ
class JuminzeiInput {
  final double monthlyJuminzei; // 毎月の住民税額
  final String prefecture; // 居住都道府県
  final int dependents; // 扶養家族の人数

  JuminzeiInput({
    required this.monthlyJuminzei,
    required this.prefecture,
    required this.dependents,
  });
}

/// 住民税逆算の結果データ
class JuminzeiResult {
  final double estimatedAnnualIncome; // 推定年収
  final double estimatedMonthlyIncome; // 推定月収
  final double annualJuminzei; // 年間住民税合計
  final double shotokuwari; // 所得割
  final double kintouwari; // 均等割
  final double taxableIncome; // 課税所得（推定）
  final double salaryDeduction; // 給与所得控除（推定）

  JuminzeiResult({
    required this.estimatedAnnualIncome,
    required this.estimatedMonthlyIncome,
    required this.annualJuminzei,
    required this.shotokuwari,
    required this.kintouwari,
    required this.taxableIncome,
    required this.salaryDeduction,
  });
}
