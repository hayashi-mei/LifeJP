import 'package:flutter/material.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';

import '../../../models/currency_model.dart';
import '../models/house_simulation_model.dart';
import 'cost_result_card.dart';

/// タブ③：年間税金シミュレーション
class AnnualTaxTab extends StatefulWidget {
  final CurrencyRate? currencyRate;

  const AnnualTaxTab({super.key, this.currencyRate});

  @override
  State<AnnualTaxTab> createState() => _AnnualTaxTabState();
}

class _AnnualTaxTabState extends State<AnnualTaxTab> {
  double _propertyPrice = 30000000;
  String _propertyType = HouseSimulationModel.newMansion;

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
    final tax = HouseSimulationModel.calcAnnualTax(_propertyPrice, _propertyType);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
          const SizedBox(height: 12),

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

          CostResultCard(
            disclaimer: l10n.houseSimTaxDisclaimer,
            children: [
              CostResultRow(
                label: '${l10n.fixedAssetTax}（${l10n.yearUnit}）',
                amountYen: tax['fixedAsset']!,
                currencyRate: widget.currencyRate,
              ),
              CostResultRow(
                label: '${l10n.cityPlanningTax}（${l10n.yearUnit}）',
                amountYen: tax['cityPlanning']!,
                currencyRate: widget.currencyRate,
              ),
              const Divider(height: 16),
              CostResultRow(
                label: l10n.annualTaxTotal,
                amountYen: tax['total']!,
                currencyRate: widget.currencyRate,
                isBold: true,
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(l10n.perMonth, style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${l10n.approxLabel} ${HouseSimulationModel.formatYen(tax['perMonth']!)}',
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      if (widget.currencyRate != null)
                        Text(
                          widget.currencyRate!.formatConverted(tax['perMonth']!),
                          style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
                        ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
