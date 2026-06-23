import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';

import '../../../models/currency_model.dart';
import '../models/car_simulation_model.dart';
import 'car_result_card.dart';

/// タブ②：年間維持費シミュレーター
class CarMaintenanceTab extends StatefulWidget {
  final CurrencyRate? currencyRate;

  const CarMaintenanceTab({super.key, this.currencyRate});

  @override
  State<CarMaintenanceTab> createState() => _CarMaintenanceTabState();
}

class _CarMaintenanceTabState extends State<CarMaintenanceTab> {
  String _displacement = CarSimulationModel.under1500;
  double _monthlyInsurance = 10000;
  double _monthlyKm = 500;
  double _fuelEfficiency = 15;
  double _gasolinePrice = 175;

  late final TextEditingController _gasolineController;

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
  void initState() {
    super.initState();
    _gasolineController = TextEditingController(text: '${_gasolinePrice.round()}');
  }

  @override
  void dispose() {
    _gasolineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final costs = CarSimulationModel.calcAnnualCosts(
      displacement: _displacement,
      monthlyInsurance: _monthlyInsurance,
      monthlyKm: _monthlyKm,
      fuelEfficiency: _fuelEfficiency,
      gasolinePrice: _gasolinePrice,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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

          Text(l10n.optionalInsurance, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          Text(
            CarSimulationModel.formatYen(_monthlyInsurance),
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: CarSimTheme.textDark),
          ),
          Slider(
            value: _monthlyInsurance,
            min: 3000,
            max: 30000,
            divisions: 27,
            activeColor: CarSimTheme.primary,
            onChanged: (v) => setState(() => _monthlyInsurance = v),
          ),
          const SizedBox(height: 8),

          Text(l10n.monthlyKm, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          Text(
            '${_monthlyKm.round()} km',
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: CarSimTheme.textDark),
          ),
          Slider(
            value: _monthlyKm,
            min: 100,
            max: 3000,
            divisions: 29,
            activeColor: CarSimTheme.primary,
            onChanged: (v) => setState(() => _monthlyKm = v),
          ),
          const SizedBox(height: 8),

          Text(l10n.fuelEfficiency, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          Text(
            '${_fuelEfficiency.toStringAsFixed(1)} km/L',
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: CarSimTheme.textDark),
          ),
          Slider(
            value: _fuelEfficiency,
            min: 5,
            max: 30,
            divisions: 50,
            activeColor: CarSimTheme.primary,
            onChanged: (v) => setState(() => _fuelEfficiency = double.parse(v.toStringAsFixed(1))),
          ),
          const SizedBox(height: 8),

          Text(l10n.gasolinePrice, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          TextField(
            controller: _gasolineController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              suffixText: '円/L',
            ),
            onChanged: (v) {
              final parsed = double.tryParse(v);
              if (parsed != null && parsed > 0) {
                setState(() => _gasolinePrice = parsed);
              }
            },
          ),
          const SizedBox(height: 20),

          CarResultCard(
            disclaimer: l10n.carSimInsuranceDisclaimer,
            children: [
              CarResultRow(
                label: '${l10n.automobileTaxAnnual}（${l10n.yearUnit}）',
                amountYen: costs['autoTax']!,
                currencyRate: widget.currencyRate,
              ),
              CarResultRow(
                label: '${l10n.inspectionFee}（${l10n.yearUnit}）',
                amountYen: costs['inspection']!,
                currencyRate: widget.currencyRate,
              ),
              CarResultRow(
                label: '${l10n.optionalInsuranceAnnual}（${l10n.yearUnit}）',
                amountYen: costs['insurance']!,
                currencyRate: widget.currencyRate,
              ),
              CarResultRow(
                label: '${l10n.gasolineCost}（${l10n.yearUnit}）',
                amountYen: costs['gasoline']!,
                currencyRate: widget.currencyRate,
              ),
              const Divider(height: 16),
              CarResultRow(
                label: l10n.annualTotal,
                amountYen: costs['total']!,
                currencyRate: widget.currencyRate,
                isBold: true,
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(l10n.monthlyBreakdown, style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${l10n.approxLabel} ${CarSimulationModel.formatYen(costs['monthly']!)}',
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      if (widget.currencyRate != null)
                        Text(
                          widget.currencyRate!.formatConverted(costs['monthly']!),
                          style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
                        ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                l10n.parkingNote,
                style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
