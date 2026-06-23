import 'dart:async';

import 'package:geolocator/geolocator.dart';

/// 現在地の取得を担当するサービス
class LocationService {
  /// 位置情報取得のタイムアウト（秒）
  static const Duration _locationTimeout = Duration(seconds: 10);

  /// 現在地を取得する（権限チェック込み）
  static Future<Position?> getCurrentPosition() async {
    // 位置情報サービスが有効かチェック
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return null; // 位置情報サービスがOFFの場合はnullを返す
    }

    // 位置情報の権限チェック
    LocationPermission permission = await Geolocator.checkPermission();

    // 権限が拒否されていた場合はリクエストする
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return null; // ユーザーが拒否した場合はnullを返す
      }
    }

    // 永久に拒否されている場合はnullを返す
    if (permission == LocationPermission.deniedForever) {
      return null;
    }

    // 現在地を取得（タイムアウト付き）
    try {
      return await Geolocator.getCurrentPosition(
        // high はシミュレーター等で応答が遅くハングしやすいため medium を使用
        desiredAccuracy: LocationAccuracy.medium,
        timeLimit: _locationTimeout,
      );
    } on TimeoutException {
      // GPS応答が遅い場合は最後に取得した位置を使う
      return await Geolocator.getLastKnownPosition();
    } catch (_) {
      // その他のエラー時も最後に取得した位置を試す
      return await Geolocator.getLastKnownPosition();
    }
  }

  /// 2点間の距離をkm単位で計算する
  static double calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    final distanceInMeters = Geolocator.distanceBetween(lat1, lon1, lat2, lon2);
    return distanceInMeters / 1000; // メートルをkmに変換
  }
}
