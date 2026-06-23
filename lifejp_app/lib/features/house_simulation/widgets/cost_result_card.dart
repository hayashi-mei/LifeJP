import 'package:flutter/material.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';

import '../../../models/currency_model.dart';
import '../models/house_simulation_model.dart';

/// 入力値などのメイン金額表示（円＋母国通貨換算）
class YenAmountLabel extends StatelessWidget {
  final double amountYen;
  final CurrencyRate? currencyRate;
  final double fontSize;

  const YenAmountLabel({
    super.key,
    required this.amountYen,
    this.currencyRate,
    this.fontSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          HouseSimulationModel.formatYen(amountYen),
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF0C447C),
          ),
        ),
        if (currencyRate != null) ...[
          const SizedBox(height: 2),
          Text(
            currencyRate!.formatConverted(amountYen),
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
        ],
      ],
    );
  }
}

/// 現在の為替レート情報バナー（言語設定に応じた母国通貨）
class CurrencyRateBanner extends StatelessWidget {
  final CurrencyRate? currencyRate;
  final bool isLoadingRate;

  const CurrencyRateBanner({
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
        color: const Color(0xFFE6F1FB),
        child: Row(
          children: [
            const SizedBox(
              height: 14,
              width: 14,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Color(0xFF2B6CB0),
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
      color: const Color(0xFFE6F1FB),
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

/// 金額表示用の共通カード行
class CostResultRow extends StatelessWidget {
  final String label;
  final double amountYen;
  final CurrencyRate? currencyRate;
  final bool isBold;
  final bool showCurrency;

  const CostResultRow({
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
                HouseSimulationModel.formatYen(amountYen),
                style: TextStyle(
                  fontSize: isBold ? 14 : 12,
                  fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
                  color: const Color(0xFF0C447C),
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

/// 結果一覧を表示する共通カード
class CostResultCard extends StatelessWidget {
  final List<Widget> children;
  final String? disclaimer;

  const CostResultCard({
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
        color: const Color(0xFFE6F1FB),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF85B7EB), width: 0.5),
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
