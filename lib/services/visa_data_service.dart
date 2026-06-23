import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/visa_type_model.dart';

/// 在留資格マスタデータをJSONから読み込むサービス
class VisaDataService {
  static List<VisaTypeModel>? _cache;

  /// visa_types.json を読み込み List<VisaTypeModel> を返す
  static Future<List<VisaTypeModel>> loadVisaTypes() async {
    if (_cache != null) return _cache!;

    final jsonString = await rootBundle.loadString('assets/data/visa_types.json');
    final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
    _cache = jsonList
        .map((item) => VisaTypeModel.fromJson(item as Map<String, dynamic>))
        .toList();
    return _cache!;
  }

  /// id で在留資格を1件取得する
  static Future<VisaTypeModel?> findById(String id) async {
    final types = await loadVisaTypes();
    try {
      return types.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  /// テスト用：キャッシュをクリアする
  static void clearCache() => _cache = null;
}
