import 'package:flutter/material.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';

/// ビザチェッカー画面（仮実装）
class VisaScreen extends StatelessWidget {
  const VisaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.visaChecker)),
      body: Center(child: Text(l10n.preparing)),
    );
  }
}
