import '../models/salary_model.dart';

/// 給料・税金の計算ロジックをまとめたクラス
/// 計算式を1箇所に集約することで、税制改正時の修正を楽にする
class SalaryCalculator {
  /// 手取りを計算するメイン関数
  static SalaryResult calculate(SalaryInput input) {
    // 総支給額 = 月収 + 交通費
    final totalSalary = input.monthlyAmount + input.commuteAllowance;

    // 標準報酬月額は通常、交通費を含めて計算する（簡易版として総支給額を使用）
    final standardMonthlyAmount = totalSalary;

    // 健康保険料（標準報酬月額 × 5.00%）※会社と折半した自己負担分
    final healthInsurance = standardMonthlyAmount * 0.05;

    // 厚生年金（標準報酬月額 × 9.15%）※自己負担分
    final pension = standardMonthlyAmount * 0.0915;

    // 雇用保険（総支給額 × 0.6%）
    final employmentInsurance = totalSalary * 0.006;

    // 介護保険（40歳以上のみ、標準報酬月額 × 0.91%）
    final careInsurance = input.age >= 40 ? standardMonthlyAmount * 0.0091 : 0.0;

    // 課税対象額 = 総支給額 - 社会保険料合計
    final socialInsuranceTotal =
        healthInsurance + pension + employmentInsurance + careInsurance;
    final taxableAmount = totalSalary - socialInsuranceTotal;

    // 所得税の計算（簡易版：扶養人数に応じた控除を適用）
    final incomeTax = _calculateIncomeTax(taxableAmount, input.dependents);

    // 住民税（目安）：年収から概算で月割りする簡易計算
    // ※本来は前年所得から計算するが、MVPでは当年の月収から概算する
    final residentTax = _calculateResidentTaxEstimate(taxableAmount, input.dependents);

    // 手取り = 総支給額 - 社会保険料 - 所得税 - 住民税
    final takeHomePay =
        totalSalary - socialInsuranceTotal - incomeTax - residentTax;

    return SalaryResult(
      totalSalary: totalSalary,
      healthInsurance: healthInsurance,
      pension: pension,
      employmentInsurance: employmentInsurance,
      careInsurance: careInsurance,
      incomeTax: incomeTax,
      residentTax: residentTax,
      takeHomePay: takeHomePay,
    );
  }

  /// 所得税の簡易計算（扶養人数で控除額を変える）
  static double _calculateIncomeTax(double taxableAmount, int dependents) {
    // 扶養控除：1人あたり概算で月3万円分の控除とする簡易ロジック
    final dependentDeduction = dependents * 30000;
    final adjustedAmount = taxableAmount - dependentDeduction;

    if (adjustedAmount <= 0) return 0;

    // 簡易税率：課税対象額に応じて源泉徴収税額表に近い概算率を適用
    if (adjustedAmount < 200000) {
      return adjustedAmount * 0.05;
    } else if (adjustedAmount < 400000) {
      return adjustedAmount * 0.10;
    } else {
      return adjustedAmount * 0.20;
    }
  }

  /// 住民税の概算計算（当年の課税対象額から月割り換算）
  static double _calculateResidentTaxEstimate(double taxableAmount, int dependents) {
    final dependentDeduction = dependents * 30000;
    final adjustedAmount = taxableAmount - dependentDeduction;
    if (adjustedAmount <= 0) return 0;

    // 住民税は所得割10% + 均等割（月割り換算で約417円）
    final shotokuwari = adjustedAmount * 0.10;
    const kintouwariMonthly = 417.0; // 年5,000円 ÷ 12
    return shotokuwari + kintouwariMonthly;
  }

  /// 住民税額から年収を逆算するメイン関数
  static JuminzeiResult calculateFromJuminzei(JuminzeiInput input) {
    // 年間住民税合計
    final annualJuminzei = input.monthlyJuminzei * 12;

    // 均等割（固定5,000円）
    const kintouwari = 5000.0;

    // 所得割 = 年間住民税合計 - 均等割
    final shotokuwari = annualJuminzei - kintouwari;

    // 課税所得 = 所得割 ÷ 税率（10%）
    final taxableIncome = shotokuwari / 0.10;

    // 所得控除合計（扶養人数 × 33万円の概算 + 基礎控除43万円）
    final deductionTotal = 430000 + (input.dependents * 330000);

    // 合計所得金額
    final totalIncome = taxableIncome + deductionTotal;

    // 給与所得控除（簡易：給与収入に応じた概算テーブル）
    final salaryDeduction = _estimateSalaryDeduction(totalIncome);

    // 推定年収 = 合計所得金額 + 給与所得控除
    final estimatedAnnualIncome = totalIncome + salaryDeduction;
    final estimatedMonthlyIncome = estimatedAnnualIncome / 12;

    return JuminzeiResult(
      estimatedAnnualIncome: estimatedAnnualIncome,
      estimatedMonthlyIncome: estimatedMonthlyIncome,
      annualJuminzei: annualJuminzei,
      shotokuwari: shotokuwari,
      kintouwari: kintouwari,
      taxableIncome: taxableIncome,
      salaryDeduction: salaryDeduction,
    );
  }

  /// 給与所得控除額を概算するヘルパー関数（2020年以降の制度に基づく簡易テーブル）
  static double _estimateSalaryDeduction(double income) {
    if (income <= 1625000) return 550000;
    if (income <= 1800000) return income * 0.4 - 100000;
    if (income <= 3600000) return income * 0.3 + 80000;
    if (income <= 6600000) return income * 0.2 + 440000;
    if (income <= 8500000) return income * 0.1 + 1100000;
    return 1950000; // 上限
  }
}
