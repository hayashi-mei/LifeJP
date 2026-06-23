import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';

import '../../../models/currency_model.dart';
import '../models/house_simulation_model.dart';
import 'cost_result_card.dart';

/// タブ①：初期費用計算
class InitialCostTab extends StatefulWidget {
  final CurrencyRate? currencyRate;

  const InitialCostTab({super.key, this.currencyRate});

  @override
  State<InitialCostTab> createState() => _InitialCostTabState();
}

class _InitialCostTabState extends State<InitialCostTab> {
  // 物件価格（500万〜1億円）
  double _propertyPrice = 30000000;
  String _propertyType = HouseSimulationModel.newMansion;

  /// 物件種別の表示名を取得する
  String _propertyTypeLabel(AppLocalizations l10n, String type) {
    switch (type) {
      case HouseSimulationModel.newMansion:
        return l10n.newMansion;
      case HouseSimulationModel.usedMansion:
        return l10n.usedMansion;
      case HouseSimulationModel.newHouse:
        return l10n.newHouse;
      case HouseSimulationModel.usedHouse:
        return l10n.usedHouse;
      default:
        return type;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final costs = HouseSimulationModel.calcInitialCosts(_propertyPrice, _propertyType);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 物件価格スライダー
          Text(l10n.propertyPrice, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          YenAmountLabel(
            amountYen: _propertyPrice,
            currencyRate: widget.currencyRate,
          ),
          Slider(
            value: _propertyPrice,
            min: 5000000,
            max: 100000000,
            divisions: 19,
            activeColor: const Color(0xFF2B6CB0),
            onChanged: (v) => setState(() => _propertyPrice = v),
          ),
          // 物件価格の直接入力
          TextField(
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              hintText: l10n.propertyPrice,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              suffixText: '円',
            ),
            onChanged: (v) {
              final parsed = double.tryParse(v);
              if (parsed != null && parsed >= 5000000 && parsed <= 100000000) {
                setState(() => _propertyPrice = parsed);
              }
            },
          ),
          const SizedBox(height: 16),

          // 物件の種類
          Text(l10n.propertyType, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _propertyType,
            decoration: InputDecoration(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            items: [
              HouseSimulationModel.newMansion,
              HouseSimulationModel.usedMansion,
              HouseSimulationModel.newHouse,
              HouseSimulationModel.usedHouse,
            ].map((type) => DropdownMenuItem(
                  value: type,
                  child: Text(_propertyTypeLabel(l10n, type)),
                )).toList(),
            onChanged: (v) {
              if (v != null) setState(() => _propertyType = v);
            },
          ),
          const SizedBox(height: 20),

          // 結果カード
          CostResultCard(
            disclaimer: l10n.houseSimCostDisclaimer,
            children: [
              CostResultRow(
                label: l10n.brokerageFee,
                amountYen: costs['brokerage']!,
                currencyRate: widget.currencyRate,
              ),
              CostResultRow(
                label: l10n.registrationTax,
                amountYen: costs['registration']!,
                currencyRate: widget.currencyRate,
              ),
              CostResultRow(
                label: l10n.stampTax,
                amountYen: costs['stamp']!,
                currencyRate: widget.currencyRate,
              ),
              CostResultRow(
                label: l10n.fireInsurance,
                amountYen: costs['fire']!,
                currencyRate: widget.currencyRate,
              ),
              CostResultRow(
                label: l10n.otherCosts,
                amountYen: costs['other']!,
                currencyRate: widget.currencyRate,
              ),
              const Divider(height: 16),
              CostResultRow(
                label: l10n.miscTotal,
                amountYen: costs['total']!,
                currencyRate: widget.currencyRate,
                isBold: true,
              ),
              const SizedBox(height: 8),
              CostResultRow(
                label: l10n.grandTotal,
                amountYen: costs['grandTotal']!,
                currencyRate: widget.currencyRate,
                isBold: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
