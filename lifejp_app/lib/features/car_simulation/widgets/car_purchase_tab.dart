import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';

import '../../../models/currency_model.dart';
import '../models/car_simulation_model.dart';
import 'car_result_card.dart';

/// タブ①：購入費用計算
class CarPurchaseTab extends StatefulWidget {
  final CurrencyRate? currencyRate;

  const CarPurchaseTab({super.key, this.currencyRate});

  @override
  State<CarPurchaseTab> createState() => _CarPurchaseTabState();
}

class _CarPurchaseTabState extends State<CarPurchaseTab> {
  double _carPrice = 2000000;
  String _displacement = CarSimulationModel.under1500;
  bool _isNew = true;

  String _displacementLabel(AppLocalizations l10n, String code) {
    switch (code) {
      case CarSimulationModel.kei:
        return l10n.displacementKei;
      case CarSimulationModel.under1000:
        return l10n.displacementUnder1000;
      case CarSimulationModel.under1500:
        return l10n.displacementUnder1500;
      case CarSimulationModel.under2000:
        return l10n.displacementUnder2000;
      case CarSimulationModel.over2000:
        return l10n.displacementOver2000;
      default:
        return code;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final costs = CarSimulationModel.calcPurchaseCosts(
      price: _carPrice,
      displacement: _displacement,
      isNew: _isNew,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.carPrice, style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
          const SizedBox(height: 4),
          CarPriceLabel(amountYen: _carPrice, currencyRate: widget.currencyRate),
          Slider(
            value: _carPrice,
            min: 500000,
            max: 10000000,
            divisions: 190,
            activeColor: CarSimTheme.primary,
            onChanged: (v) => setState(() => _carPrice = v),
          ),
          TextField(
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              hintText: l10n.carPrice,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              suffixText: '円',
            ),
            onChanged: (v) {
              final parsed = double.tryParse(v);
              if (parsed != null && parsed >= 500000 && parsed <= 10000000) {
                setState(() => _carPrice = parsed);
              }
            },
          ),
          const SizedBox(height: 16),

          Text(l10n.displacement, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: _displacement,
            decoration: InputDecoration(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            items: CarSimulationModel.displacementOptions
                .map((d) => DropdownMenuItem(value: d, child: Text(_displacementLabel(l10n, d))))
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => _displacement = v);
            },
          ),
          const SizedBox(height: 16),

          Text(l10n.newOrUsed, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Row(
            children: [
              ChoiceChip(
                label: Text(l10n.newCar),
                selected: _isNew,
                onSelected: (_) => setState(() => _isNew = true),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: Text(l10n.usedCar),
                selected: !_isNew,
                onSelected: (_) => setState(() => _isNew = false),
              ),
            ],
          ),
          const SizedBox(height: 20),

          CarResultCard(
            disclaimer: l10n.carSimTaxDisclaimer,
            children: [
              CarResultRow(
                label: l10n.consumptionTax,
                amountYen: costs['consumptionTax']!,
                currencyRate: widget.currencyRate,
              ),
              CarResultRow(
                label: l10n.automobileTax,
                amountYen: costs['automobileTax']!,
                currencyRate: widget.currencyRate,
              ),
              CarResultRow(
                label: l10n.weightTax,
                amountYen: costs['weightTax']!,
                currencyRate: widget.currencyRate,
              ),
              CarResultRow(
                label: l10n.compulsoryInsurance,
                amountYen: costs['insurance']!,
                currencyRate: widget.currencyRate,
              ),
              CarResultRow(
                label: l10n.dealerFees,
                amountYen: costs['dealerFees']!,
                currencyRate: widget.currencyRate,
              ),
              const Divider(height: 16),
              CarResultRow(
                label: l10n.purchaseMiscTotal,
                amountYen: costs['miscTotal']!,
                currencyRate: widget.currencyRate,
                isBold: true,
              ),
              const SizedBox(height: 8),
              CarResultRow(
                label: l10n.purchaseGrandTotal,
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
