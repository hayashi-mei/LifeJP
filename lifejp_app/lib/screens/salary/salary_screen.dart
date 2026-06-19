import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';
import '../../constants/app_colors.dart';
import '../../widgets/common_app_bar.dart';
import '../../widgets/ad_banner_widget.dart';
import '../../widgets/client_banner_widget.dart';
import '../../models/salary_model.dart';
import '../../services/salary_calculator.dart';
import 'salary_result_screen.dart';
import 'juminzei_result_screen.dart';

/// 給料計算 入力画面
/// タブで「手取り計算」と「住民税逆算」を切り替える
class SalaryScreen extends StatefulWidget {
  const SalaryScreen({super.key});

  @override
  State<SalaryScreen> createState() => _SalaryScreenState();
}

class _SalaryScreenState extends State<SalaryScreen> {
  // 現在選んでいるタブ（0: 手取り計算, 1: 住民税逆算）
  int _selectedTab = 0;

  // 給与形態（0:月給, 1:時給, 2:日給, 3:年俸）
  int _salaryType = 0;

  // 入力用のコントローラー（テキストフィールドの値を管理する）
  final _monthlyController = TextEditingController();
  final _commuteController = TextEditingController(text: '0');

  // 扶養家族・年齢はセレクトで選択する
  int _dependents = 0;
  int _age = 30;

  // 住民税逆算用の入力
  final _juminzeiController = TextEditingController();
  int _juminzeiDependents = 0;
  String _prefecture = '東京都';

  /// 給与形態の選択肢ラベル（言語に応じて変わる）
  List<String> _salaryTypeLabels(AppLocalizations l10n) => [
        l10n.salaryTypeMonthly,
        l10n.salaryTypeHourly,
        l10n.salaryTypeDaily,
        l10n.salaryTypeAnnual,
      ];

  @override
  void dispose() {
    // 画面が破棄されるときにコントローラーも破棄してメモリリークを防ぐ
    _monthlyController.dispose();
    _commuteController.dispose();
    _juminzeiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CommonAppBar(
        subtitle: l10n.salaryCalculator,
        title: _selectedTab == 0 ? l10n.calculateTakeHome : l10n.calculateFromJuminzei,
        backgroundColor: AppColors.amber,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // クライアント広告バナー（税理士PR）
            const ClientBannerWidget(text: '確定申告サポート 佐藤税理士事務所'),
            const SizedBox(height: 16),

            // タブ切替
            _buildTabSwitcher(l10n),
            const SizedBox(height: 16),

            // タブによって表示する入力フォームを切り替える
            if (_selectedTab == 0)
              _buildSalaryInputForm(l10n)
            else
              _buildJuminzeiInputForm(l10n),
          ],
        ),
      ),
      bottomNavigationBar: const AdBannerWidget(),
    );
  }

  /// タブ切替ウィジェット
  Widget _buildTabSwitcher(AppLocalizations l10n) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          _buildTabButton(l10n.tabTakeHome, 0),
          _buildTabButton(l10n.tabJuminzei, 1),
        ],
      ),
    );
  }

  Widget _buildTabButton(String label, int index) {
    final isActive = _selectedTab == index;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          color: isActive ? AppColors.amber : Colors.transparent,
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: isActive ? Colors.white : Colors.grey.shade700,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  /// 給与形態に応じた収入ラベルを返す
  String _incomeLabel(AppLocalizations l10n) {
    switch (_salaryType) {
      case 1:
        return l10n.salaryTypeHourly;
      case 2:
        return l10n.salaryTypeDaily;
      case 3:
        return l10n.salaryTypeAnnual;
      default:
        return l10n.monthlyIncome;
    }
  }

  /// 「手取り計算」タブの入力フォーム
  Widget _buildSalaryInputForm(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.salaryType, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 6),
        _buildSalaryTypeSwitcher(l10n),
        const SizedBox(height: 16),

        _buildTextField(
          label: _incomeLabel(l10n),
          controller: _monthlyController,
          unit: '円',
        ),
        const SizedBox(height: 12),
        _buildTextField(
          label: l10n.commuteAllowance,
          controller: _commuteController,
          unit: '円',
        ),
        const SizedBox(height: 12),
        _buildIntSelectField(
          label: l10n.dependents,
          value: _dependents,
          min: 0,
          max: 100,
          unit: '人',
          onChanged: (value) => setState(() => _dependents = value),
        ),
        const SizedBox(height: 12),
        _buildIntSelectField(
          label: l10n.age,
          value: _age,
          min: 0,
          max: 200,
          unit: '歳',
          onChanged: (value) => setState(() => _age = value),
        ),
        const SizedBox(height: 20),

        _buildCalculateButton(
          label: l10n.calculate,
          onPressed: _onCalculatePressed,
        ),
      ],
    );
  }

  /// 給与形態の切替（月給・時給・日給・年俸）
  Widget _buildSalaryTypeSwitcher(AppLocalizations l10n) {
    final labels = _salaryTypeLabels(l10n);
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: List.generate(labels.length, (index) {
          final isActive = _salaryType == index;
          return Expanded(
            child: InkWell(
              onTap: () => setState(() => _salaryType = index),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                color: isActive ? AppColors.amber : Colors.transparent,
                alignment: Alignment.center,
                child: Text(
                  labels[index],
                  style: TextStyle(
                    fontSize: 12,
                    color: isActive ? Colors.white : Colors.grey.shade700,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  /// 「住民税逆算」タブの入力フォーム
  Widget _buildJuminzeiInputForm(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(
          label: l10n.monthlyJuminzei,
          controller: _juminzeiController,
          unit: '円/月',
        ),
        const SizedBox(height: 12),

        Text(l10n.prefecture, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButton<String>(
            value: _prefecture,
            isExpanded: true,
            underline: const SizedBox(),
            items: ['東京都', '大阪府', '福岡県', 'その他']
                .map((pref) => DropdownMenuItem(value: pref, child: Text(pref)))
                .toList(),
            onChanged: (value) {
              setState(() => _prefecture = value ?? '東京都');
            },
          ),
        ),
        const SizedBox(height: 12),

        _buildIntSelectField(
          label: l10n.dependents,
          value: _juminzeiDependents,
          min: 0,
          max: 100,
          unit: '人',
          onChanged: (value) => setState(() => _juminzeiDependents = value),
        ),
        const SizedBox(height: 12),

        // 説明文（注意書き）
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            l10n.juminzeiNote,
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ),
        const SizedBox(height: 20),

        _buildCalculateButton(
          label: l10n.calculateAnnualIncome,
          onPressed: _onJuminzeiCalculatePressed,
        ),
      ],
    );
  }

  /// 共通テキストフィールド
  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String unit,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number, // 数字キーボードを表示
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly, // 数字のみ入力可能
          ],
          decoration: InputDecoration(
            suffixText: unit,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
        ),
      ],
    );
  }

  /// 数値セレクト（扶養人数・年齢など）
  Widget _buildIntSelectField({
    required String label,
    required int value,
    required int min,
    required int max,
    required String unit,
    required ValueChanged<int> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Expanded(
                child: DropdownButton<int>(
                  value: value,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: List.generate(max - min + 1, (index) {
                    final number = min + index;
                    return DropdownMenuItem(
                      value: number,
                      child: Text('$number'),
                    );
                  }),
                  onChanged: (selected) {
                    if (selected != null) onChanged(selected);
                  },
                ),
              ),
              Text(unit, style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
            ],
          ),
        ),
      ],
    );
  }

  /// 計算ボタン（共通デザイン）
  Widget _buildCalculateButton({required String label, required VoidCallback onPressed}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.amber,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      ),
    );
  }

  /// 「計算する」ボタンが押されたときの処理（手取り計算）
  void _onCalculatePressed() {
    final l10n = AppLocalizations.of(context)!;

    // 入力チェック：未入力やおかしい値ならエラーを表示する
    final monthlyAmount = double.tryParse(_monthlyController.text);
    final commute = double.tryParse(_commuteController.text) ?? 0;

    if (monthlyAmount == null || monthlyAmount <= 0) {
      _showError(l10n.errorInvalidSalary);
      return;
    }

    // 給与形態に応じて月収に変換する（時給・日給は簡易的に固定の労働時間/日数で概算）
    double convertedMonthly;
    switch (_salaryType) {
      case 1: // 時給 → 月収（1日8時間 × 月20日で概算）
        convertedMonthly = monthlyAmount * 8 * 20;
        break;
      case 2: // 日給 → 月収（月20日で概算）
        convertedMonthly = monthlyAmount * 20;
        break;
      case 3: // 年俸 → 月収
        convertedMonthly = monthlyAmount / 12;
        break;
      default: // 月給はそのまま
        convertedMonthly = monthlyAmount;
    }

    final input = SalaryInput(
      salaryType: _salaryTypeLabels(l10n)[_salaryType],
      monthlyAmount: convertedMonthly,
      commuteAllowance: commute,
      dependents: _dependents,
      age: _age,
    );

    // 計算実行
    final result = SalaryCalculator.calculate(input);

    // 結果画面に遷移する（計算結果を渡す）
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => SalaryResultScreen(result: result)),
    );
  }

  /// 「年収を逆算する」ボタンが押されたときの処理
  void _onJuminzeiCalculatePressed() {
    final l10n = AppLocalizations.of(context)!;
    final monthlyJuminzei = double.tryParse(_juminzeiController.text);

    if (monthlyJuminzei == null || monthlyJuminzei <= 0) {
      _showError(l10n.errorInvalidJuminzei);
      return;
    }

    final input = JuminzeiInput(
      monthlyJuminzei: monthlyJuminzei,
      prefecture: _prefecture,
      dependents: _juminzeiDependents,
    );

    final result = SalaryCalculator.calculateFromJuminzei(input);

    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => JuminzeiResultScreen(result: result)),
    );
  }

  /// エラーメッセージを画面下部に表示する共通関数
  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red.shade400),
    );
  }
}
