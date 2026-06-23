import 'package:flutter/material.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../../models/currency_model.dart';
import '../../../providers/locale_provider.dart';
import '../../../services/currency_service.dart';
import '../../../widgets/ad_banner_widget.dart';
import '../../../widgets/common_app_bar.dart';
import '../widgets/car_maintenance_tab.dart';
import '../widgets/car_purchase_tab.dart';
import '../widgets/car_result_card.dart';
import '../widgets/license_guide_tab.dart';

/// 車を買うシミュレーション メイン画面（3タブ構成）
class CarSimulationScreen extends StatefulWidget {
  const CarSimulationScreen({super.key});

  @override
  State<CarSimulationScreen> createState() => _CarSimulationScreenState();
}

class _CarSimulationScreenState extends State<CarSimulationScreen>
    with SingleTickerProviderStateMixin {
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

  void _onLocaleChanged() {
    _loadCurrencyRateIfNeeded(force: true);
  }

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
        subtitle: l10n.carSim,
        title: l10n.carSimSub,
        backgroundColor: CarSimTheme.primary,
      ),
      body: Column(
        children: [
          Material(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelColor: CarSimTheme.primary,
              unselectedLabelColor: Colors.grey,
              indicatorColor: CarSimTheme.primary,
              isScrollable: true,
              tabs: [
                Tab(text: l10n.carPurchase),
                Tab(text: l10n.carMaintenance),
                Tab(text: l10n.licenseGuide),
              ],
            ),
          ),
          CarCurrencyRateBanner(
            currencyRate: _currencyRate,
            isLoadingRate: _isLoadingRate,
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                CarPurchaseTab(currencyRate: _currencyRate),
                CarMaintenanceTab(currencyRate: _currencyRate),
                const LicenseGuideTab(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AdBannerWidget(),
    );
  }
}
