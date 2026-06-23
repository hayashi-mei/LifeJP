import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';

import '../../../models/currency_model.dart';
import '../models/house_simulation_model.dart';
import 'cost_result_card.dart';

/// タブ②：住宅ローン計算
class LoanCalculatorTab extends StatefulWidget {
  final CurrencyRate? currencyRate;

  const LoanCalculatorTab({super.key, this.currencyRate});

  @override
  State<LoanCalculatorTab> createState() => _LoanCalculatorTabState();
}

class _LoanCalculatorTabState extends State<LoanCalculatorTab> {
  double _loanAmount = 20000000; // 借入額
  double _annualRate = 1.5; // 金利（年）
  int _loanYears = 35; // 返済期間
  bool _isFixedRate = false; // 金利タイプ（表示用）

  // 審査チェック用の入力
  String _residenceStatus = 'work';
  bool _hasPermanentResidency = false;
  int _yearsEmployed = 1;
  int _age = 30;

  late final TextEditingController _yearsController;
  late final TextEditingController _ageController;

  static const _loanYearOptions = [10, 15, 20, 25, 30, 35];

  @override
  void initState() {
    super.initState();
    _yearsController = TextEditingController(text: '$_yearsEmployed');
    _ageController = TextEditingController(text: '$_age');
  }

  @override
  void dispose() {
    _yearsController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  /// 審査メッセージをl10nから取得する
  String _eligibilityMessage(AppLocalizations l10n, String messageKey) {
    switch (messageKey) {
      case 'loanEligibilityPermanentGood':
        return l10n.loanEligibilityPermanentGood;
      case 'loanEligibilityPermanentCaution':
        return l10n.loanEligibilityPermanentCaution;
      case 'loanEligibilityEmployedGood':
        return l10n.loanEligibilityEmployedGood;
      case 'loanEligibilityEmployedCaution':
        return l10n.loanEligibilityEmployedCaution;
      case 'loanEligibilityStatusGood':
        return l10n.loanEligibilityStatusGood;
      case 'loanEligibilityStatusCaution':
        return l10n.loanEligibilityStatusCaution;
      case 'loanEligibilityAgeGood':
        return l10n.loanEligibilityAgeGood;
      case 'loanEligibilityAgeCaution':
        return l10n.loanEligibilityAgeCaution;
      default:
        return '';
    }
  }

  /// 審査ラベルをl10nから取得する
  String _eligibilityLabel(AppLocalizations l10n, String labelKey) {
    switch (labelKey) {
      case 'permanentResidency':
        return l10n.permanentResidency;
      case 'yearsEmployed':
        return l10n.yearsEmployed;
      case 'residenceStatus':
        return l10n.residenceStatusLabel;
      case 'age':
        return l10n.age;
      default:
        return labelKey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final loan = HouseSimulationModel.calcLoan(_loanAmount, _annualRate, _loanYears);
    final eligibility = LoanEligibilityChecker.check(
      residenceStatus: _residenceStatus,
      hasPermanentResidency: _hasPermanentResidency,
      yearsEmployed: _yearsEmployed,
      age: _age,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 借入額
          Text(l10n.loanAmount, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          YenAmountLabel(
            amountYen: _loanAmount,
            currencyRate: widget.currencyRate,
          ),
          Slider(
            value: _loanAmount,
            min: 1000000,
            max: 100000000,
            divisions: 99,
            activeColor: const Color(0xFF2B6CB0),
            onChanged: (v) => setState(() => _loanAmount = v),
          ),
          const SizedBox(height: 12),

          // 金利
          Text(l10n.annualRate, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          Text('${_annualRate.toStringAsFixed(2)}%',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF0C447C))),
          Slider(
            value: _annualRate,
            min: 0.1,
            max: 5.0,
            divisions: 98,
            activeColor: const Color(0xFF2B6CB0),
            onChanged: (v) => setState(() => _annualRate = double.parse(v.toStringAsFixed(2))),
          ),
          const SizedBox(height: 12),

          // 金利タイプトグル
          Row(
            children: [
              ChoiceChip(
                label: Text(l10n.variableRate),
                selected: !_isFixedRate,
                onSelected: (_) => setState(() => _isFixedRate = false),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: Text(l10n.fixedRate),
                selected: _isFixedRate,
                onSelected: (_) => setState(() => _isFixedRate = true),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // 返済期間
          Text(l10n.loanYears, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          DropdownButtonFormField<int>(
            value: _loanYears,
            decoration: InputDecoration(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            items: _loanYearOptions
                .map((y) => DropdownMenuItem(value: y, child: Text('$y${l10n.yearUnit}')))
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => _loanYears = v);
            },
          ),
          const SizedBox(height: 20),

          // ローン結果カード
          CostResultCard(
            children: [
              CostResultRow(
                label: l10n.monthlyPayment,
                amountYen: loan['monthly']!,
                currencyRate: widget.currencyRate,
                isBold: true,
              ),
              CostResultRow(
                label: l10n.totalPayment,
                amountYen: loan['totalPayment']!,
                currencyRate: widget.currencyRate,
              ),
              CostResultRow(
                label: l10n.totalInterest,
                amountYen: loan['totalInterest']!,
                currencyRate: widget.currencyRate,
              ),
            ],
          ),
          const SizedBox(height: 20),

          // 外国人ローン審査チェック
          Text(l10n.loanEligibility,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          _buildEligibilityInputs(l10n),
          const SizedBox(height: 12),
          ...eligibility.map((item) => _buildEligibilityChip(
                l10n,
                _eligibilityLabel(l10n, item['labelKey'] as String),
                _eligibilityMessage(l10n, item['messageKey'] as String),
                item['status'] as String,
              )),
          const SizedBox(height: 8),
          Text(
            l10n.loanEligibilityDisclaimer,
            style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  /// 審査チェック用の入力フォーム
  Widget _buildEligibilityInputs(AppLocalizations l10n) {
    return Column(
      children: [
        SwitchListTile(
          title: Text(l10n.permanentResidency),
          value: _hasPermanentResidency,
          onChanged: (v) => setState(() => _hasPermanentResidency = v),
          contentPadding: EdgeInsets.zero,
        ),
        Row(
          children: [
            Expanded(
              child: TextField(
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: l10n.yearsEmployed,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                controller: _yearsController,
                onChanged: (v) {
                  final parsed = int.tryParse(v);
                  if (parsed != null) setState(() => _yearsEmployed = parsed);
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: l10n.age,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                controller: _ageController,
                onChanged: (v) {
                  final parsed = int.tryParse(v);
                  if (parsed != null) setState(() => _age = parsed);
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: _residenceStatus,
          decoration: InputDecoration(
            labelText: l10n.residenceStatusLabel,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
          items: [
            DropdownMenuItem(value: 'permanent', child: Text(l10n.loanStatusPermanent)),
            DropdownMenuItem(value: 'spouse_of_japanese', child: Text(l10n.loanStatusSpouse)),
            DropdownMenuItem(value: 'long_term_resident', child: Text(l10n.loanStatusLongTerm)),
            DropdownMenuItem(value: 'work', child: Text(l10n.loanStatusWork)),
            DropdownMenuItem(value: 'other', child: Text(l10n.loanStatusOther)),
          ],
          onChanged: (v) {
            if (v != null) setState(() => _residenceStatus = v);
          },
        ),
      ],
    );
  }

  /// 審査結果チップ（緑＝問題なし、黄＝要注意・タップで展開）
  Widget _buildEligibilityChip(
    AppLocalizations l10n,
    String label,
    String message,
    String status,
  ) {
    final isGood = status == 'good';
    final bgColor = isGood ? Colors.green.shade50 : Colors.amber.shade50;
    final borderColor = isGood ? Colors.green.shade300 : Colors.amber.shade300;
    final iconColor = isGood ? Colors.green.shade700 : Colors.amber.shade800;

    if (isGood) {
      return Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.check_circle_outline, size: 18, color: iconColor),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: iconColor)),
                  const SizedBox(height: 2),
                  Text(message, style: TextStyle(fontSize: 11, color: Colors.grey.shade700)),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return _ExpandableEligibilityChip(
      label: label,
      message: message,
      bgColor: bgColor,
      borderColor: borderColor,
      iconColor: iconColor,
    );
  }
}

/// 要注意チップ（タップで説明文を展開・折りたたみ）
class _ExpandableEligibilityChip extends StatefulWidget {
  final String label;
  final String message;
  final Color bgColor;
  final Color borderColor;
  final Color iconColor;

  const _ExpandableEligibilityChip({
    required this.label,
    required this.message,
    required this.bgColor,
    required this.borderColor,
    required this.iconColor,
  });

  @override
  State<_ExpandableEligibilityChip> createState() => _ExpandableEligibilityChipState();
}

class _ExpandableEligibilityChipState extends State<_ExpandableEligibilityChip> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: widget.bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: widget.borderColor),
      ),
      child: InkWell(
        onTap: () => setState(() => _expanded = !_expanded),
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.warning_amber_outlined, size: 18, color: widget.iconColor),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.label,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: widget.iconColor,
                            ),
                          ),
                        ),
                        Icon(
                          _expanded ? Icons.expand_less : Icons.expand_more,
                          size: 18,
                          color: widget.iconColor,
                        ),
                      ],
                    ),
                    if (_expanded) ...[
                      const SizedBox(height: 4),
                      Text(
                        widget.message,
                        style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
