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

/// 給料計算 結果画面
class SalaryResultScreen extends StatefulWidget {
  final SalaryResult result;

  const SalaryResultScreen({super.key, required this.result});

  @override
  State<SalaryResultScreen> createState() => _SalaryResultScreenState();
}

class _SalaryResultScreenState extends State<SalaryResultScreen> {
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

    // LocaleProviderから現在の言語コードを取得する
    final localeCode = context.read<LocaleProvider>().localeCode;

    final rate = await CurrencyService.getRateForLocale(localeCode);

    if (!mounted) return;
    setState(() {
      _currencyRate = rate;
      _isLoadingRate = false;
    });
  }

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

  /// 母国通貨の換算表示ウィジェット（ローディング・換算額・レート表示）
  Widget _buildCurrencyDisplay(AppLocalizations l10n) {
    if (_isLoadingRate) {
      return Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Row(
          children: [
            const SizedBox(
              height: 14,
              width: 14,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Color(0xFF854F0B),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              l10n.currencyLoading,
              style: const TextStyle(fontSize: 11, color: Color(0xFF854F0B)),
            ),
          ],
        ),
      );
    }

    if (_currencyRate == null) {
      return const SizedBox.shrink(); // 日本語・英語は円のみ表示
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.5),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.currency_exchange, size: 12, color: Color(0xFF854F0B)),
              const SizedBox(width: 4),
              Text(
                _currencyRate!.formatConverted(widget.result.takeHomePay),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF633806),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 2),
        Text(
          l10n.currencyRate(
            _currencyRate!.ratePerJpy.toStringAsFixed(2),
            _currencyRate!.currencyCode,
          ),
          style: const TextStyle(fontSize: 10, color: Color(0xFF854F0B)),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // 現在の言語設定から翻訳データを取得する
    final l10n = AppLocalizations.of(context)!;

    // 控除合計を計算する（マイナス項目をすべて合計）
    final totalDeduction = widget.result.healthInsurance
        + widget.result.pension
        + widget.result.employmentInsurance
        + widget.result.careInsurance
        + widget.result.incomeTax
        + widget.result.residentTax;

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

            // 手取り額（大きく表示）+ 母国通貨表示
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

                  // 日本円の手取り額（メイン表示）
                  Text(
                    _formatYen(widget.result.takeHomePay),
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF412402),
                    ),
                  ),

                  // 母国通貨の換算額（言語設定が日本語・英語以外の場合のみ表示）
                  _buildCurrencyDisplay(l10n),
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
                  _buildRow(l10n.totalSalary, _formatYen(widget.result.totalSalary), isMinus: false),
                  _buildRow(l10n.healthInsurance, '- ${_formatYen(widget.result.healthInsurance)}'),
                  _buildRow(l10n.pension, '- ${_formatYen(widget.result.pension)}'),
                  _buildRow(l10n.employmentInsurance, '- ${_formatYen(widget.result.employmentInsurance)}'),
                  if (widget.result.careInsurance > 0)
                    _buildRow(l10n.careInsurance, '- ${_formatYen(widget.result.careInsurance)}'),
                  _buildRow(l10n.incomeTax, '- ${_formatYen(widget.result.incomeTax)}'),
                  _buildRow(l10n.residentTax, '- ${_formatYen(widget.result.residentTax)}', isLast: true),

                  const SizedBox(height: 8),

                  // 控除合計行（背景色付きで目立たせる）
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFCEBEB), // 薄い赤背景
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Column(
                      children: [
                        // 控除合計（円表示）
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              l10n.deductionTotal, // 多言語対応：「控除合計」
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF791F1F),
                              ),
                            ),
                            Text(
                              '- ${_formatYen(totalDeduction)}',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFA32D2D),
                              ),
                            ),
                          ],
                        ),

                        // 母国通貨換算（_currencyRate が取得できた場合のみ表示）
                        if (_currencyRate != null) ...[
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // 左側：為替レート表示（例：1円 = 16.35 MMK）
                              Text(
                                l10n.currencyRate(
                                  _currencyRate!.ratePerJpy.toStringAsFixed(2),
                                  _currencyRate!.currencyCode,
                                ),
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF791F1F),
                                ),
                              ),
                              // 右側：換算額（例：約 1,005,225 K）
                              Text(
                                l10n.deductionTotalConverted(
                                  // 数値を3桁区切りに変換してから渡す
                                  _currencyRate!.convertFromJpy(totalDeduction)
                                      .round()
                                      .toString()
                                      .replaceAllMapped(
                                        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                                        (m) => '${m[1]},',
                                      ),
                                  _currencyRate!.currencySymbol,
                                ),
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFFA32D2D),
                                ),
                              ),
                            ],
                          ),
                        ],

                        // 為替レート取得中のローディング表示
                        if (_isLoadingRate) ...[
                          const SizedBox(height: 4),
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              SizedBox(
                                width: 12,
                                height: 12,
                                child: CircularProgressIndicator(
                                  strokeWidth: 1.5,
                                  color: Color(0xFF791F1F),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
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
