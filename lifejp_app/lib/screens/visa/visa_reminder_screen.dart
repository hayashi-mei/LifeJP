import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';
import '../../constants/app_colors.dart';
import '../../models/user_visa_model.dart';
import '../../models/visa_type_model.dart';
import '../../services/visa_data_service.dart';
import '../../services/visa_notification_service.dart';
import '../../services/visa_storage_service.dart';
import '../../widgets/common_app_bar.dart';
import '../../widgets/ad_banner_widget.dart';

/// 在留期限登録・リマインド設定画面
class VisaReminderScreen extends StatefulWidget {
  final String visaTypeId;

  const VisaReminderScreen({super.key, required this.visaTypeId});

  @override
  State<VisaReminderScreen> createState() => _VisaReminderScreenState();
}

class _VisaReminderScreenState extends State<VisaReminderScreen> {
  VisaTypeModel? _visaType;
  DateTime? _expirationDate;
  bool _notifyOneMonth = true;
  bool _notifyTwoWeeks = true;
  bool _notifyThreeDays = false;
  bool _isLoading = true;
  bool _isSaving = false;
  List<UserVisaModel> _savedVisas = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final type = await VisaDataService.findById(widget.visaTypeId);
    final saved = await VisaStorageService.loadUserVisas();
    if (!mounted) return;
    setState(() {
      _visaType = type;
      _savedVisas = saved;
      _isLoading = false;
    });
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: _expirationDate ?? today.add(const Duration(days: 365)),
      firstDate: today,
      lastDate: today.add(const Duration(days: 365 * 10)),
    );
    if (picked != null) {
      setState(() => _expirationDate = picked);
    }
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;

    if (_expirationDate == null) {
      _showError(l10n.visaErrorNoDate);
      return;
    }

    if (!_notifyOneMonth && !_notifyTwoWeeks && !_notifyThreeDays) {
      _showError(l10n.visaErrorNoNotification);
      return;
    }

    setState(() => _isSaving = true);

    final userVisa = UserVisaModel(
      visaTypeId: widget.visaTypeId,
      expirationDate: _expirationDate!,
      notifyOneMonthBefore: _notifyOneMonth,
      notifyTwoWeeksBefore: _notifyTwoWeeks,
      notifyThreeDaysBefore: _notifyThreeDays,
    );

    final schedules = VisaNotificationService.calculateNotificationDates(userVisa);
    await VisaStorageService.saveUserVisa(userVisa);
    await VisaNotificationService.saveNotificationSchedule(userVisa, schedules);

    final saved = await VisaStorageService.loadUserVisas();
    if (!mounted) return;

    setState(() {
      _savedVisas = saved;
      _isSaving = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.visaSavedSuccess)),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red.shade400),
    );
  }

  String _formatDate(DateTime date) => DateFormat.yMMMd().format(date);

  String _notificationLabel(String labelKey, AppLocalizations l10n) {
    switch (labelKey) {
      case 'oneMonth':
        return l10n.visaNotifyOneMonth;
      case 'twoWeeks':
        return l10n.visaNotifyTwoWeeks;
      case 'threeDays':
        return l10n.visaNotifyThreeDays;
      default:
        return labelKey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;

    return Scaffold(
      appBar: CommonAppBar(
        subtitle: l10n.visaChecker,
        title: l10n.visaReminderTitle,
        backgroundColor: AppColors.primary,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_visaType != null) ...[
                    Text(
                      _visaType!.localizedName(locale),
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 20),
                  ],

                  Text(l10n.visaExpirationDate, style: _labelStyle),
                  const SizedBox(height: 6),
                  InkWell(
                    onTap: _pickDate,
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.calendar_today, size: 18, color: AppColors.primary),
                          const SizedBox(width: 10),
                          Text(
                            _expirationDate != null
                                ? _formatDate(_expirationDate!)
                                : l10n.visaSelectDate,
                            style: TextStyle(
                              fontSize: 14,
                              color: _expirationDate != null ? Colors.black87 : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Text(l10n.visaNotificationTiming, style: _labelStyle),
                  const SizedBox(height: 8),
                  _buildSwitch(l10n.visaNotifyOneMonth, _notifyOneMonth, (v) {
                    setState(() => _notifyOneMonth = v);
                  }),
                  _buildSwitch(l10n.visaNotifyTwoWeeks, _notifyTwoWeeks, (v) {
                    setState(() => _notifyTwoWeeks = v);
                  }),
                  _buildSwitch(l10n.visaNotifyThreeDays, _notifyThreeDays, (v) {
                    setState(() => _notifyThreeDays = v);
                  }),
                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isSaving ? null : _save,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: _isSaving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            )
                          : Text(l10n.visaSave, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                    ),
                  ),
                  const SizedBox(height: 32),

                  if (_savedVisas.isNotEmpty) ...[
                    Text(l10n.visaRegisteredSection, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    ..._savedVisas.map((visa) => _buildSavedVisaCard(visa, l10n, locale)),
                  ],
                ],
              ),
            ),
      bottomNavigationBar: const AdBannerWidget(),
    );
  }

  TextStyle get _labelStyle =>
      const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500);

  Widget _buildSwitch(String label, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label, style: const TextStyle(fontSize: 14)),
      value: value,
      activeTrackColor: AppColors.primary.withValues(alpha: 0.5),
      activeThumbColor: AppColors.primary,
      onChanged: onChanged,
    );
  }

  Widget _buildSavedVisaCard(UserVisaModel visa, AppLocalizations l10n, String locale) {
    final schedules = VisaNotificationService.calculateNotificationDates(visa);
    final visaName = _visaType?.id == visa.visaTypeId
        ? _visaType!.localizedName(locale)
        : visa.visaTypeId;

    return FutureBuilder<VisaTypeModel?>(
      future: VisaDataService.findById(visa.visaTypeId),
      builder: (context, snapshot) {
        final name = snapshot.data?.localizedName(locale) ?? visaName;
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F7F5),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE5E4DF)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text(
                '${l10n.visaExpirationDate}: ${_formatDate(visa.expirationDate)}',
                style: const TextStyle(fontSize: 13),
              ),
              if (schedules.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(l10n.visaNextNotification, style: _labelStyle),
                ...schedules.map(
                  (s) => Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      '${_notificationLabel(s.labelKey, l10n)}: ${_formatDate(s.notifyDate)}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
