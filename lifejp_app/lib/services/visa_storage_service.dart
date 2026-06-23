import '../models/user_visa_model.dart';

/// ユーザーの在留期限情報を Supabase に保存するサービス（仮実装）
class VisaStorageService {
  static final List<UserVisaModel> _localStore = [];

  /// UserVisaModel を Supabase に保存する
  static Future<void> saveUserVisa(UserVisaModel userVisa) async {
    // TODO: Supabase 接続後に以下に置き換える
    //
    // final supabase = Supabase.instance.client;
    // await supabase.from('user_visas').upsert(userVisa.toJson());

    await Future.delayed(const Duration(milliseconds: 300));
    _localStore.removeWhere((v) => v.visaTypeId == userVisa.visaTypeId);
    _localStore.add(userVisa);
  }

  /// 保存済みの在留期限情報を取得する
  static Future<List<UserVisaModel>> loadUserVisas() async {
    // TODO: Supabase 接続後に以下に置き換える
    //
    // final supabase = Supabase.instance.client;
    // final response = await supabase.from('user_visas').select();
    // return (response as List)
    //     .map((json) => UserVisaModel.fromJson(json as Map<String, dynamic>))
    //     .toList();

    await Future.delayed(const Duration(milliseconds: 200));
    return List.unmodifiable(_localStore);
  }

  /// 指定した visaTypeId の在留期限情報を取得する
  static Future<UserVisaModel?> findByVisaTypeId(String visaTypeId) async {
    final visas = await loadUserVisas();
    try {
      return visas.firstWhere((v) => v.visaTypeId == visaTypeId);
    } catch (_) {
      return null;
    }
  }
}
