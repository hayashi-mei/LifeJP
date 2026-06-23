import 'package:flutter/material.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';

import '../../../models/currency_model.dart';
import '../models/car_simulation_model.dart';

/// 車シミュレーション共通テーマカラー
class CarSimTheme {
  static const Color primary = Color(0xFF00838F);
  static const Color textDark = Color(0xFF00695C);
  static const Color cardBg = Color(0xFFE0F2F1);
  static const Color cardBorder = Color(0xFF80CBC4);
}

/// 車両価格などのメイン金額表示（万円＋母国通貨換算）
class CarPriceLabel extends StatelessWidget {
  final double amountYen;
  final CurrencyRate? currencyRate;

  const CarPriceLabel({
    super.key,
    required this.amountYen,
    this.currencyRate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          CarSimulationModel.formatManYen(amountYen),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: CarSimTheme.textDark,
          ),
        ),
        if (currencyRate != null) ...[
          const SizedBox(height: 2),
          Text(
            currencyRate!.formatConverted(amountYen),
            style: const TextStyle(fontSize: 13, color: CarSimTheme.primary),
          ),
        ],
      ],
    );
  }
}

/// 為替レート情報バナー
class CarCurrencyRateBanner extends StatelessWidget {
  final CurrencyRate? currencyRate;
  final bool isLoadingRate;

  const CarCurrencyRateBanner({
    super.key,
    required this.currencyRate,
    required this.isLoadingRate,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (isLoadingRate) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        color: CarSimTheme.cardBg,
        child: Row(
          children: [
            const SizedBox(
              height: 14,
              width: 14,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: CarSimTheme.primary,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              l10n.currencyLoading,
              style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
            ),
          ],
        ),
      );
    }

    if (currencyRate == null) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: CarSimTheme.cardBg,
      child: Row(
        children: [
          Icon(Icons.currency_exchange, size: 14, color: Colors.grey.shade700),
          const SizedBox(width: 6),
          Text(
            l10n.currencyRate(
              currencyRate!.ratePerJpy.toStringAsFixed(2),
              currencyRate!.currencyCode,
            ),
            style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }
}

/// 金額表示行
class CarResultRow extends StatelessWidget {
  final String label;
  final double amountYen;
  final CurrencyRate? currencyRate;
  final bool isBold;
  final bool showCurrency;

  const CarResultRow({
    super.key,
    required this.label,
    required this.amountYen,
    this.currencyRate,
    this.isBold = false,
    this.showCurrency = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: isBold ? 13 : 12,
                fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
                color: Colors.grey.shade800,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                CarSimulationModel.formatYen(amountYen),
                style: TextStyle(
                  fontSize: isBold ? 14 : 12,
                  fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
                  color: CarSimTheme.textDark,
                ),
              ),
              if (showCurrency && currencyRate != null) ...[
                const SizedBox(height: 2),
                Text(
                  currencyRate!.formatConverted(amountYen),
                  style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// 結果一覧カード
class CarResultCard extends StatelessWidget {
  final List<Widget> children;
  final String? disclaimer;

  const CarResultCard({
    super.key,
    required this.children,
    this.disclaimer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: CarSimTheme.cardBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: CarSimTheme.cardBorder, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...children,
          if (disclaimer != null) ...[
            const SizedBox(height: 10),
            Text(
              disclaimer!,
              style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
            ),
          ],
        ],
      ),
    );
  }
}
