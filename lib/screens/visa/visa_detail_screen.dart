import 'package:flutter/material.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';
import '../../constants/app_colors.dart';
import '../../models/faq_item.dart';
import '../../models/visa_type_model.dart';
import '../../services/visa_data_service.dart';
import '../../services/client_ad_service.dart';
import '../../utils/visa_duration_color.dart';
import '../../widgets/common_app_bar.dart';
import '../../widgets/ad_banner_widget.dart';
import '../../widgets/client_banner_widget.dart';
import '../../widgets/client_card_widget.dart';
import 'visa_reminder_screen.dart';

/// 在留資格詳細画面
class VisaDetailScreen extends StatefulWidget {
  final String visaTypeId;

  const VisaDetailScreen({super.key, required this.visaTypeId});

  @override
  State<VisaDetailScreen> createState() => _VisaDetailScreenState();
}

class _VisaDetailScreenState extends State<VisaDetailScreen> {
  VisaTypeModel? _visaType;
  bool _isLoading = true;
  int _docsTabIndex = 0;
  String _clientBannerText = '';

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final type = await VisaDataService.findById(widget.visaTypeId);
    final ad = await ClientAdService.fetchAdForScreen('visa');
    if (!mounted) return;
    setState(() {
      _visaType = type;
      _clientBannerText = ad?.text ?? '';
      _isLoading = false;
    });
  }

  String _sideJobLabel(String canSideJob, AppLocalizations l10n) {
    switch (canSideJob) {
      case 'allowed':
        return l10n.visaSideJobAllowed;
      case 'permission_required':
        return l10n.visaSideJobPermissionRequired;
      default:
        return l10n.visaSideJobNotAllowed;
    }
  }

  String _workStatusContent(AppLocalizations l10n, String locale) {
    final status = _visaType!.canWork ? l10n.visaWorkAllowed : l10n.visaWorkNotAllowed;
    final note = _visaType!.localizedWorkNote(locale);
    return '$status\n$note';
  }

  String _sideJobContent(AppLocalizations l10n) {
    final label = _sideJobLabel(_visaType!.canSideJob, l10n);
    if (_visaType!.canSideJob == 'permission_required') {
      return '$label\n${l10n.visaSideJobPermissionNote}';
    }
    return label;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;

    return Scaffold(
      appBar: CommonAppBar(
        subtitle: l10n.visaChecker,
        title: l10n.visaDetailTitle,
        backgroundColor: AppColors.primary,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _visaType == null
              ? Center(child: Text(l10n.visaNotFound))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_clientBannerText.isNotEmpty)
                        ClientBannerWidget(text: _clientBannerText),
                      const SizedBox(height: 12),

                      Text(
                        _visaType!.localizedName(locale),
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 20),

                      _buildSectionTitle(l10n.visaCanDoTitle),
                      const SizedBox(height: 8),
                      _buildCanDoTable(l10n, locale),
                      const SizedBox(height: 24),

                      _buildSectionTitle(l10n.visaFaqTitle),
                      const SizedBox(height: 8),
                      ..._visaType!.localizedFaqs(locale).asMap().entries.map(
                            (entry) => _FaqTile(
                              index: entry.key,
                              faq: entry.value,
                            ),
                          ),
                      const SizedBox(height: 24),

                      _buildSectionTitle(l10n.visaRequiredDocsTitle),
                      const SizedBox(height: 8),
                      _buildDocsTabSwitcher(l10n),
                      const SizedBox(height: 12),
                      _buildDocsList(locale, l10n),
                      const SizedBox(height: 16),

                      ClientCardWidget(
                        title: l10n.visaClientCardTitle,
                        description: l10n.visaClientCardDesc,
                      ),
                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => VisaReminderScreen(visaTypeId: widget.visaTypeId),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text(
                            l10n.visaRegisterExpiration,
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
      bottomNavigationBar: const AdBannerWidget(),
    );
  }

  Widget _buildCanDoTable(AppLocalizations l10n, String locale) {
    return Table(
      columnWidths: const {
        0: FixedColumnWidth(110),
        1: FlexColumnWidth(),
      },
      border: TableBorder.all(color: Colors.grey.shade300, width: 0.5),
      defaultVerticalAlignment: TableCellVerticalAlignment.top,
      children: [
        TableRow(
          decoration: BoxDecoration(color: Colors.grey.shade100),
          children: [
            _tableHeaderCell(l10n.visaTableItem),
            _tableHeaderCell(l10n.visaTableContent),
          ],
        ),
        TableRow(
          children: [
            _tableLabelCell(l10n.visaWorkStatus),
            _tableContentCell(_workStatusContent(l10n, locale)),
          ],
        ),
        TableRow(
          children: [
            _tableLabelCell(l10n.visaSideJobTitle),
            _tableContentCell(_sideJobContent(l10n)),
          ],
        ),
        TableRow(
          children: [
            _tableLabelCell(l10n.visaDurationTitle),
            TableCell(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: _visaType!.durationOptions
                      .map((d) => _DurationChip(duration: d))
                      .toList(),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _tableHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _tableLabelCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Text(
        text,
        style: TextStyle(fontSize: 12, color: Colors.grey.shade700, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _tableContentCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Text(text, style: const TextStyle(fontSize: 13)),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
    );
  }

  Widget _buildDocsTabSwitcher(AppLocalizations l10n) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          _buildDocsTab(l10n.visaDocsRenewalTab, 0),
          _buildDocsTab(l10n.visaDocsChangeTab, 1),
        ],
      ),
    );
  }

  Widget _buildDocsTab(String label, int index) {
    final isActive = _docsTabIndex == index;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _docsTabIndex = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          color: isActive ? AppColors.primary : Colors.transparent,
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: isActive ? Colors.white : Colors.grey.shade700,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDocsList(String locale, AppLocalizations l10n) {
    final docs = _docsTabIndex == 0
        ? _visaType!.localizedRequiredDocsRenewal(locale)
        : _visaType!.localizedRequiredDocsChange(locale);

    if (docs.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          l10n.visaDocsChangeNotApplicable,
          style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          textAlign: TextAlign.center,
        ),
      );
    }

    return Column(
      children: docs
          .map(
            (doc) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.check_box_outline_blank, size: 18, color: AppColors.primary),
                  const SizedBox(width: 8),
                  Expanded(child: Text(doc, style: const TextStyle(fontSize: 13))),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _DurationChip extends StatelessWidget {
  final String duration;

  const _DurationChip({required this.duration});

  @override
  Widget build(BuildContext context) {
    final bgColor = getDurationBackgroundColor(duration);
    final textColor = getDurationTextColor(duration);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: getDurationColor(duration).withValues(alpha: 0.4)),
      ),
      child: Text(
        duration,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: textColor),
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  final int index;
  final FaqItem faq;

  const _FaqTile({required this.index, required this.faq});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(left: 4, bottom: 12),
        title: Text(
          'Q${index + 1}. ${faq.question}',
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              faq.answer,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade800, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}
