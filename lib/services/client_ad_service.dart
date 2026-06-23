/// クライアント広告（行政書士・税理士・病院などのPR）の情報を表すクラス
class ClientAd {
  final String id;
  final String text; // 表示文言
  final String screenType; // 'visa' / 'hospital' / 'salary' のどの画面用か

  ClientAd({required this.id, required this.text, required this.screenType});
}

/// クライアント広告データを取得するサービス
/// 現在は仮データ（ダミーデータ）を返す。
/// 将来的には Rails API（例：GET /api/client_ads?screen=salary）に置き換える。
class ClientAdService {
  /// 指定した画面用のクライアント広告を1件取得する
  static Future<ClientAd?> fetchAdForScreen(String screenType) async {
    // TODO: ここを将来的に下記のような本物のAPI呼び出しに置き換える
    //
    // final response = await http.get(
    //   Uri.parse('${dotenv.env['API_BASE_URL']}/client_ads?screen=$screenType'),
    // );
    // if (response.statusCode == 200) {
    //   final data = jsonDecode(response.body);
    //   return ClientAd.fromJson(data);
    // }
    // return null;

    // 今は仮データを返す（画面ごとに固定の文言）
    await Future.delayed(const Duration(milliseconds: 200)); // 通信っぽさの再現

    switch (screenType) {
      case 'visa':
        return ClientAd(id: '1', text: 'ビザ更新のご相談 山田行政書士事務所', screenType: 'visa');
      case 'hospital':
        return ClientAd(id: '2', text: '多言語対応 さくらクリニック', screenType: 'hospital');
      case 'salary':
        return ClientAd(id: '3', text: '確定申告サポート 佐藤税理士事務所', screenType: 'salary');
      default:
        return null;
    }
  }
}
