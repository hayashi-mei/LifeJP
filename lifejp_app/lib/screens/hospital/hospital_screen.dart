import 'package:flutter/material.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';

/// 病院ガイド画面（仮実装）
class HospitalScreen extends StatelessWidget {
  const HospitalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.hospitalGuide)),
      body: Center(child: Text(l10n.preparing)),
    );
  }
}
