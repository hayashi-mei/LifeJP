import 'package:flutter/material.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';
import '../../constants/app_colors.dart';
import '../../models/visa_type_model.dart';
import '../../services/visa_data_service.dart';
import '../../widgets/common_app_bar.dart';
import '../../widgets/ad_banner_widget.dart';
import 'visa_detail_screen.dart';

/// 在留資格選択画面
class VisaListScreen extends StatefulWidget {
  const VisaListScreen({super.key});

  @override
  State<VisaListScreen> createState() => _VisaListScreenState();
}

class _VisaListScreenState extends State<VisaListScreen> {
  List<VisaTypeModel> _allTypes = [];
  List<VisaTypeModel> _filteredTypes = [];
  bool _isLoading = true;
  final _searchController = TextEditingController();

  static const _categoryOrder = ['work', 'status', 'activity'];

  @override
  void initState() {
    super.initState();
    _loadData();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    final types = await VisaDataService.loadVisaTypes();
    if (!mounted) return;
    setState(() {
      _allTypes = types;
      _filteredTypes = types;
      _isLoading = false;
    });
  }

  void _onSearchChanged() {
    final query = _searchController.text.trim().toLowerCase();
    final locale = Localizations.localeOf(context).languageCode;
    setState(() {
      if (query.isEmpty) {
        _filteredTypes = _allTypes;
      } else {
        _filteredTypes = _allTypes.where((type) {
          final name = type.localizedName(locale).toLowerCase();
          return name.contains(query);
        }).toList();
      }
    });
  }

  String _categoryLabel(String category, AppLocalizations l10n) {
    switch (category) {
      case 'work':
        return l10n.visaCategoryWork;
      case 'status':
        return l10n.visaCategoryStatus;
      case 'activity':
        return l10n.visaCategoryActivity;
      default:
        return category;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;

    return Scaffold(
      appBar: CommonAppBar(
        subtitle: l10n.visaChecker,
        title: l10n.visaSelectVisa,
        backgroundColor: AppColors.primary,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: l10n.visaSearchHint,
                      prefixIcon: const Icon(Icons.search, size: 20),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      isDense: true,
                    ),
                  ),
                ),
                Expanded(
                  child: _filteredTypes.isEmpty
                      ? Center(
                          child: Text(
                            l10n.visaNoResults,
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        )
                      : ListView(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          children: _buildGroupedList(l10n, locale),
                        ),
                ),
              ],
            ),
      bottomNavigationBar: const AdBannerWidget(),
    );
  }

  List<Widget> _buildGroupedList(AppLocalizations l10n, String locale) {
    final widgets = <Widget>[];

    for (final category in _categoryOrder) {
      final items = _filteredTypes.where((t) => t.category == category).toList();
      if (items.isEmpty) continue;

      widgets.add(
        Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 6),
          child: Text(
            _categoryLabel(category, l10n),
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ),
      );

      for (final type in items) {
        widgets.add(
          _VisaListTile(
            name: type.localizedName(locale),
            canWork: type.canWork,
            workLabel: type.canWork ? l10n.visaWorkAllowed : l10n.visaWorkNotAllowed,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => VisaDetailScreen(visaTypeId: type.id),
                ),
              );
            },
          ),
        );
      }
    }

    return widgets;
  }
}

class _VisaListTile extends StatelessWidget {
  final String name;
  final bool canWork;
  final String workLabel;
  final VoidCallback onTap;

  const _VisaListTile({
    required this.name,
    required this.canWork,
    required this.workLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F7F5),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE5E4DF)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    workLabel,
                    style: TextStyle(
                      fontSize: 11,
                      color: canWork ? AppColors.green : Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}
