import 'package:flutter/material.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../../models/currency_model.dart';
import '../../../providers/locale_provider.dart';
import '../../../services/currency_service.dart';
import '../../../widgets/ad_banner_widget.dart';
import '../../../widgets/common_app_bar.dart';
import '../widgets/annual_tax_tab.dart';
import '../widgets/cost_result_card.dart';
import '../widgets/initial_cost_tab.dart';
import '../widgets/loan_calculator_tab.dart';

/// 家を買うシミュレーション メイン画面（3タブ構成）
class HouseSimulationScreen extends StatefulWidget {
  const HouseSimulationScreen({super.key});

  @override
  State<HouseSimulationScreen> createState() => _HouseSimulationScreenState();
}

class _HouseSimulationScreenState extends State<HouseSimulationScreen>
    with SingleTickerProviderStateMixin {
  // 家を買う機能のテーマカラー（青）
  static const Color _themeColor = Color(0xFF2B6CB0);

  CurrencyRate? _currencyRate;
  bool _isLoadingRate = true;
  late TabController _tabController;
  LocaleProvider? _localeProvider;
  String? _loadedLocaleCode;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final provider = context.read<LocaleProvider>();
    if (_localeProvider != provider) {
      _localeProvider?.removeListener(_onLocaleChanged);
      _localeProvider = provider;
      _localeProvider!.addListener(_onLocaleChanged);
    }
    _loadCurrencyRateIfNeeded();
  }

  @override
  void dispose() {
    _localeProvider?.removeListener(_onLocaleChanged);
    _tabController.dispose();
    super.dispose();
  }

  /// 言語変更時に為替レートを再取得する
  void _onLocaleChanged() {
    _loadCurrencyRateIfNeeded(force: true);
  }

  /// 為替レートを取得する（言語設定に応じた母国通貨）
  Future<void> _loadCurrencyRateIfNeeded({bool force = false}) async {
    if (!mounted) return;
    final localeCode = _localeProvider?.localeCode ?? 'ja';
    if (!force && _loadedLocaleCode == localeCode && !_isLoadingRate) return;

    _loadedLocaleCode = localeCode;
    setState(() => _isLoadingRate = true);

    final rate = await CurrencyService.getRateForLocale(localeCode);
    if (!mounted || _loadedLocaleCode != localeCode) return;
    setState(() {
      _currencyRate = rate;
      _isLoadingRate = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CommonAppBar(
        subtitle: l10n.houseSim,
        title: l10n.houseSimSub,
        backgroundColor: _themeColor,
      ),
      body: Column(
        children: [
          // タブバー
          Material(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelColor: _themeColor,
              unselectedLabelColor: Colors.grey,
              indicatorColor: _themeColor,
              tabs: [
                Tab(text: l10n.initialCost),
                Tab(text: l10n.loanCalc),
                Tab(text: l10n.annualTax),
              ],
            ),
          ),
          // 言語設定に応じた為替レート表示
          CurrencyRateBanner(
            currencyRate: _currencyRate,
            isLoadingRate: _isLoadingRate,
          ),
          // タブコンテンツ
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                InitialCostTab(currencyRate: _currencyRate),
                LoanCalculatorTab(currencyRate: _currencyRate),
                AnnualTaxTab(currencyRate: _currencyRate),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AdBannerWidget(),
    );
  }
}
