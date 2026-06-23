import 'package:flutter/material.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../constants/app_colors.dart';
import '../../models/currency_model.dart';
import '../../models/salary_model.dart';
import '../../providers/locale_provider.dart';
import '../../services/currency_service.dart';
import '../../widgets/ad_banner_widget.dart';
import '../../widgets/client_banner_widget.dart';
import '../../widgets/common_app_bar.dart';

/// 住民税逆算 結果画面
class JuminzeiResultScreen extends StatefulWidget {
  final JuminzeiResult result;

  const JuminzeiResultScreen({super.key, required this.result});

  @override
  State<JuminzeiResultScreen> createState() => _JuminzeiResultScreenState();
}

class _JuminzeiResultScreenState extends State<JuminzeiResultScreen> {
  CurrencyRate? _currencyRate; // 取得した為替レート（nullの場合は円のみ表示）
  bool _isLoadingRate = true; // 為替レート取得中かどうか

  @override
  void initState() {
    super.initState();
    // initStateではcontextが未準備のため、描画後に為替レートを取得する
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadCurrencyRate());
  }

  /// 現在の言語設定に応じた為替レートを取得する
  Future<void> _loadCurrencyRate() async {
    if (!mounted) return;

    final localeCode = context.read<LocaleProvider>().localeCode;
    final rate = await CurrencyService.getRateForLocale(localeCode);

    if (!mounted) return;
    setState(() {
      _currencyRate = rate;
      _isLoadingRate = false;
    });
  }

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

  /// 指定金額の母国通貨換算表示（推定年収・推定月収で使い回す）
  Widget _buildConvertedAmount(double jpyAmount, {double fontSize = 12}) {
    if (_isLoadingRate || _currencyRate == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Text(
        _currencyRate!.formatConverted(jpyAmount),
        style: TextStyle(fontSize: fontSize, color: const Color(0xFF633806)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CommonAppBar(
        subtitle: l10n.calculateFromJuminzei,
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

            // 推定年収（大きく表示）+ 母国通貨換算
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
                    l10n.estimatedAnnualIncome,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF854F0B)),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '約 ${_formatYen(widget.result.estimatedAnnualIncome)}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF412402),
                    ),
                  ),
                  // 推定年収の母国通貨換算
                  _buildConvertedAmount(widget.result.estimatedAnnualIncome, fontSize: 14),
                  const SizedBox(height: 8),
                  Text(
                    '${l10n.estimatedMonthlyIncome} ${_formatYen(widget.result.estimatedMonthlyIncome)}',
                    style: const TextStyle(fontSize: 12, color: Color(0xFF854F0B)),
                  ),
                  // 推定月収の母国通貨換算
                  _buildConvertedAmount(widget.result.estimatedMonthlyIncome),

                  // 為替レート表示
                  if (_isLoadingRate)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        children: [
                          const SizedBox(
                            height: 12,
                            width: 12,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Color(0xFF854F0B),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            l10n.currencyLoading,
                            style: const TextStyle(fontSize: 10, color: Color(0xFF854F0B)),
                          ),
                        ],
                      ),
                    )
                  else if (_currencyRate != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        l10n.currencyRate(
                          _currencyRate!.ratePerJpy.toStringAsFixed(2),
                          _currencyRate!.currencyCode,
                        ),
                        style: const TextStyle(fontSize: 10, color: Color(0xFF854F0B)),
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
                  const Text('計算の内訳', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  _buildRow(l10n.annualJuminzeiTotal, _formatYen(widget.result.annualJuminzei)),
                  _buildRow(l10n.shotokuwari, _formatYen(widget.result.shotokuwari)),
                  _buildRow(l10n.kintouwari, _formatYen(widget.result.kintouwari)),
                  _buildRow(l10n.taxableIncome, _formatYen(widget.result.taxableIncome)),
                  _buildRow(l10n.salaryDeduction, _formatYen(widget.result.salaryDeduction), isLast: true),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                l10n.juminzeiDisclaimer,
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 16),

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

  Widget _buildRow(String label, String value, {bool isLast = false}) {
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
          Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
