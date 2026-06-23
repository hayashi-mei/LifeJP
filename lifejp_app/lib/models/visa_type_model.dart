import 'faq_item.dart';

/// 在留資格マスタのモデル
class VisaTypeModel {
  final String id;
  final String nameJa;
  final String nameEn;
  final String nameMy;
  final String category; // 'work' / 'status' / 'activity'
  final bool canWork;
  final String workNoteJa;
  final String workNoteEn;
  final String workNoteMy;
  final String canSideJob; // 'allowed' / 'not_allowed' / 'permission_required'
  final List<String> durationOptions;
  final List<FaqItem> faqsJa;
  final List<FaqItem> faqsEn;
  final List<FaqItem> faqsMy;
  final List<String> requiredDocsRenewalJa;
  final List<String> requiredDocsRenewalEn;
  final List<String> requiredDocsRenewalMy;
  final List<String> requiredDocsChangeJa;
  final List<String> requiredDocsChangeEn;
  final List<String> requiredDocsChangeMy;

  const VisaTypeModel({
    required this.id,
    required this.nameJa,
    required this.nameEn,
    required this.nameMy,
    required this.category,
    required this.canWork,
    required this.workNoteJa,
    required this.workNoteEn,
    required this.workNoteMy,
    required this.canSideJob,
    required this.durationOptions,
    required this.faqsJa,
    required this.faqsEn,
    required this.faqsMy,
    required this.requiredDocsRenewalJa,
    required this.requiredDocsRenewalEn,
    required this.requiredDocsRenewalMy,
    required this.requiredDocsChangeJa,
    required this.requiredDocsChangeEn,
    required this.requiredDocsChangeMy,
  });

  static List<FaqItem> _parseFaqs(List<dynamic> raw) {
    return raw.map((item) {
      if (item is Map<String, dynamic>) {
        return FaqItem.fromJson(item);
      }
      // 旧形式（質問文字列のみ）との後方互換
      return FaqItem(question: item as String, answer: '');
    }).toList();
  }

  factory VisaTypeModel.fromJson(Map<String, dynamic> json) {
    return VisaTypeModel(
      id: json['id'] as String,
      nameJa: json['nameJa'] as String,
      nameEn: json['nameEn'] as String,
      nameMy: json['nameMy'] as String,
      category: json['category'] as String,
      canWork: json['canWork'] as bool,
      workNoteJa: json['workNoteJa'] as String,
      workNoteEn: json['workNoteEn'] as String,
      workNoteMy: json['workNoteMy'] as String,
      canSideJob: json['canSideJob'] as String,
      durationOptions: List<String>.from(json['durationOptions'] as List),
      faqsJa: _parseFaqs(json['faqsJa'] as List),
      faqsEn: _parseFaqs(json['faqsEn'] as List),
      faqsMy: _parseFaqs(json['faqsMy'] as List),
      requiredDocsRenewalJa: List<String>.from(json['requiredDocsRenewalJa'] as List),
      requiredDocsRenewalEn: List<String>.from(json['requiredDocsRenewalEn'] as List),
      requiredDocsRenewalMy: List<String>.from(json['requiredDocsRenewalMy'] as List),
      requiredDocsChangeJa: List<String>.from(json['requiredDocsChangeJa'] as List? ?? []),
      requiredDocsChangeEn: List<String>.from(json['requiredDocsChangeEn'] as List? ?? []),
      requiredDocsChangeMy: List<String>.from(json['requiredDocsChangeMy'] as List? ?? []),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'nameJa': nameJa,
        'nameEn': nameEn,
        'nameMy': nameMy,
        'category': category,
        'canWork': canWork,
        'workNoteJa': workNoteJa,
        'workNoteEn': workNoteEn,
        'workNoteMy': workNoteMy,
        'canSideJob': canSideJob,
        'durationOptions': durationOptions,
        'faqsJa': faqsJa.map((f) => f.toJson()).toList(),
        'faqsEn': faqsEn.map((f) => f.toJson()).toList(),
        'faqsMy': faqsMy.map((f) => f.toJson()).toList(),
        'requiredDocsRenewalJa': requiredDocsRenewalJa,
        'requiredDocsRenewalEn': requiredDocsRenewalEn,
        'requiredDocsRenewalMy': requiredDocsRenewalMy,
        'requiredDocsChangeJa': requiredDocsChangeJa,
        'requiredDocsChangeEn': requiredDocsChangeEn,
        'requiredDocsChangeMy': requiredDocsChangeMy,
      };

  String localizedName(String languageCode) {
    switch (languageCode) {
      case 'en':
        return nameEn;
      case 'my':
        return nameMy;
      default:
        return nameJa;
    }
  }

  String localizedWorkNote(String languageCode) {
    switch (languageCode) {
      case 'en':
        return workNoteEn;
      case 'my':
        return workNoteMy;
      default:
        return workNoteJa;
    }
  }

  List<FaqItem> localizedFaqs(String languageCode) {
    switch (languageCode) {
      case 'en':
        return faqsEn;
      case 'my':
        return faqsMy;
      default:
        return faqsJa;
    }
  }

  List<String> localizedRequiredDocsRenewal(String languageCode) {
    switch (languageCode) {
      case 'en':
        return requiredDocsRenewalEn;
      case 'my':
        return requiredDocsRenewalMy;
      default:
        return requiredDocsRenewalJa;
    }
  }

  List<String> localizedRequiredDocsChange(String languageCode) {
    switch (languageCode) {
      case 'en':
        return requiredDocsChangeEn;
      case 'my':
        return requiredDocsChangeMy;
      default:
        return requiredDocsChangeJa;
    }
  }
}
