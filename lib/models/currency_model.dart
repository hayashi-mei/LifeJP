/// 為替レート情報を表すクラス
class CurrencyRate {
  final String currencyCode; // 通貨コード（例：'MMK'）
  final String currencyName; // 通貨名（例：'ミャンマーチャット'）
  final String currencySymbol; // 通貨記号（例：'K'）
  final double ratePerJpy; // 1円あたりの外貨レート（例：1円 = 16.35MMK）
  final DateTime updatedAt; // レート更新日時

  CurrencyRate({
    required this.currencyCode,
    required this.currencyName,
    required this.currencySymbol,
    required this.ratePerJpy,
    required this.updatedAt,
  });

  /// 金額（円）を母国通貨に変換する
  double convertFromJpy(double jpyAmount) {
    return jpyAmount * ratePerJpy;
  }

  /// 変換した金額を表示用の文字列に変換する
  /// 例：'約 3,243,800 K'
  String formatConverted(double jpyAmount) {
    final converted = convertFromJpy(jpyAmount);
    final formatted = _formatNumber(converted.round());
    return '約 $formatted $currencySymbol';
  }

  /// 数値を3桁区切りにフォーマットする
  String _formatNumber(int number) {
    final str = number.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) buffer.write(',');
      buffer.write(str[i]);
    }
    return buffer.toString();
  }

  /// JSONからCurrencyRateを作るファクトリメソッド（キャッシュの読み書き用）
  factory CurrencyRate.fromJson(Map<String, dynamic> json) {
    return CurrencyRate(
      currencyCode: json['currencyCode'],
      currencyName: json['currencyName'],
      currencySymbol: json['currencySymbol'],
      ratePerJpy: json['ratePerJpy'].toDouble(),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currencyCode': currencyCode,
      'currencyName': currencyName,
      'currencySymbol': currencySymbol,
      'ratePerJpy': ratePerJpy,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}

/// 言語コードと通貨コードのマッピング
/// 日本語・英語はnull（円のみ表示）
const Map<String, String?> localeToCurrencyCode = {
  'my': 'MMK', // ミャンマー語 → ミャンマーチャット
  'vi': 'VND', // ベトナム語   → ベトナムドン
  'ne': 'NPR', // ネパール語   → ネパールルピー
  'tl': 'PHP', // タガログ語   → フィリピンペソ
  'id': 'IDR', // インドネシア語 → インドネシアルピア
  'ja': null, // 日本語       → 円のみ
  'en': null, // 英語         → 円のみ
};

/// 通貨コードの基本情報（コード→通貨名・記号のマスター）
const Map<String, Map<String, String>> currencyMaster = {
  'MMK': {'name': 'ミャンマーチャット', 'symbol': 'K'},
  'VND': {'name': 'ベトナムドン', 'symbol': '₫'},
  'NPR': {'name': 'ネパールルピー', 'symbol': '₨'},
  'PHP': {'name': 'フィリピンペソ', 'symbol': '₱'},
  'IDR': {'name': 'インドネシアルピア', 'symbol': 'Rp'},
};
