/// 病院1件分のデータを表すクラス
class Hospital {
  final String placeId; // Google Places APIのID（一意識別子）
  final String name; // 病院名
  final String address; // 住所
  final double latitude; // 緯度
  final double longitude; // 経度
  final double? rating; // 評価（0〜5、データがない場合はnull）
  final String? phoneNumber; // 電話番号
  final bool isOpen; // 現在営業中かどうか
  final List<String> types; // 診療種別（'hospital', 'dentist'など）
  final double distanceKm; // 現在地からの距離（km）
  final bool isMultilingual; // 多言語対応かどうか（将来的にDBで管理）

  Hospital({
    required this.placeId,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    this.rating,
    this.phoneNumber,
    required this.isOpen,
    required this.types,
    required this.distanceKm,
    this.isMultilingual = false,
  });

  /// Google Places APIのレスポンス（JSON）からHospitalオブジェクトを作るファクトリメソッド
  factory Hospital.fromPlacesApi(Map<String, dynamic> json, double distanceKm) {
    final geometry = json['geometry']['location'];
    return Hospital(
      placeId: json['place_id'] ?? '',
      name: json['name'] ?? '',
      address: json['vicinity'] ?? '',
      latitude: geometry['lat']?.toDouble() ?? 0.0,
      longitude: geometry['lng']?.toDouble() ?? 0.0,
      rating: json['rating']?.toDouble(),
      isOpen: json['opening_hours']?['open_now'] ?? false,
      types: List<String>.from(json['types'] ?? []),
      distanceKm: distanceKm,
    );
  }
}

/// 診療科目の絞り込み条件
enum HospitalFilter {
  all, // すべて
  general, // 内科・総合
  dental, // 歯科
  pediatric, // 小児科
  gynecology, // 産婦人科
  mental, // 精神科・心療内科
  emergency, // 救急
  multilingual, // 多言語対応
}
