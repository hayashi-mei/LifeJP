import 'package:flutter/material.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';
import '../../constants/app_colors.dart';
import '../../widgets/common_app_bar.dart';
import '../../widgets/ad_banner_widget.dart';
import '../../widgets/client_banner_widget.dart';
import '../../models/salary_model.dart';

/// 給料計算 結果画面
class SalaryResultScreen extends StatelessWidget {
  final SalaryResult result;

  const SalaryResultScreen({super.key, required this.result});

  // 金額を「¥123,456」のような表示形式に変換するヘルパー関数
  String _formatYen(double amount) {
    final rounded = amount.round();
    final str = rounded.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) buffer.write(',');
      buffer.write(str[i]);
    }
    return '¥ $buffer';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CommonAppBar(
        subtitle: l10n.salaryCalculator,
        title: l10n.result,
        backgroundColor: AppColors.amber,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ClientBannerWidget(text: '確定申告サポート 佐藤税理士事務所'),
            const SizedBox(height: 16),

            // 手取り額（大きく表示）
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.amberLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.takeHomePay,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF854F0B)),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatYen(result.takeHomePay),
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF412402),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 内訳
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F7F5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('内訳', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  _buildRow(l10n.totalSalary, _formatYen(result.totalSalary), isMinus: false),
                  _buildRow(l10n.healthInsurance, '- ${_formatYen(result.healthInsurance)}'),
                  _buildRow(l10n.pension, '- ${_formatYen(result.pension)}'),
                  _buildRow(l10n.employmentInsurance, '- ${_formatYen(result.employmentInsurance)}'),
                  if (result.careInsurance > 0)
                    _buildRow(l10n.careInsurance, '- ${_formatYen(result.careInsurance)}'),
                  _buildRow(l10n.incomeTax, '- ${_formatYen(result.incomeTax)}'),
                  _buildRow(l10n.residentTax, '- ${_formatYen(result.residentTax)}', isLast: true),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 免責表示
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                l10n.disclaimer,
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 16),

            // 税理士相談ボタン
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  // TODO: 提携税理士の相談ページへ遷移する処理を後で実装
                },
                icon: const Icon(Icons.person_outline, size: 18, color: AppColors.amber),
                label: Text(l10n.consultTaxAccountant, style: const TextStyle(color: AppColors.amber)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.amber),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AdBannerWidget(),
    );
  }

  /// 内訳の1行分を作るヘルパー関数
  Widget _buildRow(String label, String value, {bool isMinus = true, bool isLast = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(bottom: BorderSide(color: Colors.grey.shade200, width: 0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isMinus ? Colors.red.shade700 : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
