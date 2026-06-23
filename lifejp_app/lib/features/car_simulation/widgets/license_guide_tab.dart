import 'package:flutter/material.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../../providers/locale_provider.dart';
import '../models/car_simulation_model.dart';
import 'car_result_card.dart';

/// タブ③：免許ガイド
class LicenseGuideTab extends StatefulWidget {
  const LicenseGuideTab({super.key});

  @override
  State<LicenseGuideTab> createState() => _LicenseGuideTabState();
}

class _LicenseGuideTabState extends State<LicenseGuideTab> {
  String _countryCode = 'MM';

  String _countryLabel(AppLocalizations l10n, String code) {
    switch (code) {
      case 'MM':
        return l10n.countryMM;
      case 'VN':
        return l10n.countryVN;
      case 'NP':
        return l10n.countryNP;
      case 'PH':
        return l10n.countryPH;
      case 'ID':
        return l10n.countryID;
      case 'TH':
        return l10n.countryTH;
      case 'CN':
        return l10n.countryCN;
      case 'KR':
        return l10n.countryKR;
      case 'US':
        return l10n.countryUS;
      case 'OTHER':
        return l10n.countryOther;
      default:
        return code;
    }
  }

  String _difficultyLabel(AppLocalizations l10n, String difficulty) {
    switch (difficulty) {
      case 'easy':
        return l10n.licenseDifficultyEasy;
      case 'medium':
        return l10n.licenseDifficultyMedium;
      case 'hard':
      default:
        return l10n.licenseDifficultyHard;
    }
  }

  Color _difficultyBgColor(String difficulty) {
    return _difficultyTextColor(difficulty).withValues(alpha: 0.12);
  }

  Color _difficultyBorderColor(String difficulty) {
    return _difficultyTextColor(difficulty).withValues(alpha: 0.5);
  }

  Color _difficultyTextColor(String difficulty) {
    switch (difficulty) {
      case 'easy':
        return Colors.green.shade700;
      case 'medium':
        return Colors.orange.shade800;
      case 'hard':
      default:
        return Colors.red.shade700;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localeCode = context.watch<LocaleProvider>().localeCode;
    final guide = LicenseGuide.getGuide(_countryCode, localeCode);
    final difficulty = guide['difficulty'] as String;
    final steps = guide['steps'] as List<String>;
    final examLanguages = guide['examLanguages'] as List<String>;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.yourCountry, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: _countryCode,
            decoration: InputDecoration(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            items: LicenseGuide.countryCodes
                .map((c) => DropdownMenuItem(value: c, child: Text(_countryLabel(l10n, c))))
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => _countryCode = v);
            },
          ),
          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: _difficultyBgColor(difficulty),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _difficultyBorderColor(difficulty)),
            ),
            child: Text(
              _difficultyLabel(l10n, difficulty),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: _difficultyTextColor(difficulty),
              ),
            ),
          ),
          const SizedBox(height: 16),

          CarResultCard(
            disclaimer: l10n.licenseDisclaimer,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(l10n.licenseFee, style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
                  Text(
                    guide['fee'] as String,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: CarSimTheme.textDark),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(l10n.licenseSteps, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              ...steps.asMap().entries.map((entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 22,
                          height: 22,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: CarSimTheme.primary,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Text(
                            '${entry.key + 1}',
                            style: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w600),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            entry.value,
                            style: TextStyle(fontSize: 12, color: Colors.grey.shade800, height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  )),
              const SizedBox(height: 8),
              Text(l10n.licenseTips, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(
                guide['tips'] as String,
                style: TextStyle(fontSize: 12, color: Colors.grey.shade700, height: 1.4),
              ),
              if (examLanguages.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(l10n.licenseExamLang, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(
                  examLanguages.join('・'),
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
