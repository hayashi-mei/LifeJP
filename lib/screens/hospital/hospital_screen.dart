import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../constants/app_colors.dart';
import '../../models/hospital_model.dart';
import '../../services/hospital_service.dart';
import '../../services/location_service.dart';
import '../../widgets/ad_banner_widget.dart';
import '../../widgets/client_banner_widget.dart';
import '../../widgets/common_app_bar.dart';
import 'hospital_detail_screen.dart';

/// 病院ガイド メイン画面
/// 地図＋リスト表示で近くの病院を検索できる
class HospitalScreen extends StatefulWidget {
  const HospitalScreen({super.key});

  @override
  State<HospitalScreen> createState() => _HospitalScreenState();
}

class _HospitalScreenState extends State<HospitalScreen> {
  // 状態管理用の変数
  Position? _currentPosition; // 現在地
  List<Hospital> _hospitals = []; // 検索結果の病院リスト
  bool _isLoading = false; // ローディング中かどうか
  bool _locationDenied = false; // 位置情報が拒否されたかどうか
  HospitalFilter _selectedFilter = HospitalFilter.all; // 選択中のフィルター
  double _selectedRadius = 3.0; // 検索半径（km）
  Set<Marker> _markers = {}; // 地図上のマーカー

  // 表示モード（地図 or リスト）
  bool _showMap = true;

  @override
  void initState() {
    super.initState();
    _init(); // 画面起動時に位置情報取得＆病院検索を実行
  }

  /// 初期化：位置情報取得 → 病院検索
  Future<void> _init() async {
    if (!mounted) return;
    setState(() => _isLoading = true);

    try {
      final position = await LocationService.getCurrentPosition();

      if (!mounted) return;

      if (position == null) {
        setState(() {
          _isLoading = false;
          _locationDenied = true;
        });
        return;
      }

      setState(() => _currentPosition = position);
      await _searchHospitals();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _locationDenied = true;
      });
    }
  }

  /// 病院を検索する（フィルター・半径変更時にも呼ばれる）
  Future<void> _searchHospitals() async {
    if (_currentPosition == null) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    if (!mounted) return;
    setState(() => _isLoading = true);

    try {
      final hospitals = await HospitalService.searchNearbyHospitals(
        latitude: _currentPosition!.latitude,
        longitude: _currentPosition!.longitude,
        radiusKm: _selectedRadius,
        filter: _selectedFilter,
      );

      if (!mounted) return;

      // 地図上のマーカーを生成する
      final markers = hospitals.map((h) => Marker(
            markerId: MarkerId(h.placeId),
            position: LatLng(h.latitude, h.longitude),
            infoWindow: InfoWindow(
              title: h.name,
              snippet: '${h.distanceKm.toStringAsFixed(1)}km',
              onTap: () => _openDetail(h),
            ),
          )).toSet();

      setState(() {
        _hospitals = hospitals;
        _markers = markers;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _hospitals = [];
        _markers = {};
        _isLoading = false;
      });
    }
  }

  /// 病院詳細画面に遷移する
  void _openDetail(Hospital hospital) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => HospitalDetailScreen(hospital: hospital),
      ),
    );
  }

  /// 電話番号を開く（url_launcher）
  Future<void> _launchPhone(String phoneNumber) async {
    final uri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CommonAppBar(
        subtitle: l10n.hospitalGuide,
        title: l10n.hospitalNearby,
        backgroundColor: AppColors.green,
      ),
      body: Column(
        children: [
          // クライアント広告バナー
          const ClientBannerWidget(
            text: '多言語対応 さくらクリニック',
            backgroundColor: Color(0xFFE1F5EE),
            borderColor: Color(0xFF5DCAA5),
            textColor: Color(0xFF085041),
          ),

          // フィルターバー
          _buildFilterBar(l10n),

          // 地図/リスト切替ボタン
          _buildViewToggle(l10n),

          // メインコンテンツ（地図 or リスト）
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _locationDenied
                    ? _buildLocationDeniedView(l10n)
                    : _showMap
                        ? _buildMapView()
                        : _buildListView(l10n),
          ),
        ],
      ),
      // 救急ワンタップボタン（FAB）
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _callEmergency(l10n),
        backgroundColor: Colors.red.shade600,
        icon: const Icon(Icons.emergency, color: Colors.white),
        label: Text(
          l10n.hospitalEmergency,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
      bottomNavigationBar: const AdBannerWidget(),
    );
  }

  /// 診療科目フィルターバー
  Widget _buildFilterBar(AppLocalizations l10n) {
    final filters = [
      (HospitalFilter.all, l10n.hospitalAll),
      (HospitalFilter.general, l10n.hospitalGeneral),
      (HospitalFilter.dental, l10n.hospitalDental),
      (HospitalFilter.pediatric, l10n.hospitalPediatric),
      (HospitalFilter.gynecology, l10n.hospitalGynecology),
      (HospitalFilter.mental, l10n.hospitalMental),
      (HospitalFilter.multilingual, l10n.hospitalMultilingual),
    ];

    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          final isSelected = _selectedFilter == filters[index].$1;
          return GestureDetector(
            onTap: () {
              setState(() => _selectedFilter = filters[index].$1);
              _searchHospitals(); // フィルター変更時に再検索
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.green : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? AppColors.green : Colors.grey.shade300,
                ),
              ),
              child: Text(
                filters[index].$2,
                style: TextStyle(
                  fontSize: 12,
                  color: isSelected ? Colors.white : Colors.grey.shade700,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// 地図/リスト切替ボタン
  Widget _buildViewToggle(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Row(
        children: [
          Text(
            l10n.hospitalCount(_hospitals.length),
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
          const Spacer(),
          // 検索半径の切替
          DropdownButton<double>(
            value: _selectedRadius,
            underline: const SizedBox(),
            style: const TextStyle(fontSize: 12, color: Colors.black87),
            items: [1.0, 3.0, 5.0]
                .map((r) => DropdownMenuItem(
                      value: r,
                      child: Text(l10n.hospitalRadiusKm(r.toInt())),
                    ))
                .toList(),
            onChanged: (value) {
              setState(() => _selectedRadius = value ?? 3.0);
              _searchHospitals();
            },
          ),
          const SizedBox(width: 8),
          // 地図/リスト切替
          IconButton(
            icon: Icon(
              _showMap ? Icons.list : Icons.map_outlined,
              color: AppColors.green,
            ),
            onPressed: () => setState(() => _showMap = !_showMap),
          ),
        ],
      ),
    );
  }

  /// Google Maps 表示
  Widget _buildMapView() {
    if (_currentPosition == null) return const SizedBox();
    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
        zoom: 14,
      ),
      myLocationEnabled: true,
      myLocationButtonEnabled: true,
      markers: _markers,
      onMapCreated: (_) {}, // 将来カメラ移動などに使う場合はコントローラーを保持する
    );
  }

  /// 病院リスト表示
  Widget _buildListView(AppLocalizations l10n) {
    if (_hospitals.isEmpty) {
      return Center(
        child: Text(
          l10n.hospitalNoResults,
          style: const TextStyle(color: Colors.grey),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: _hospitals.length + 1, // +1はクライアント広告カード用
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        // 3件目にクライアント広告カードを挿入する
        if (index == 2) {
          return _buildClientAdCard();
        }

        // 広告の分だけindexをずらす
        final hospitalIndex = index > 2 ? index - 1 : index;
        if (hospitalIndex >= _hospitals.length) return const SizedBox();

        final hospital = _hospitals[hospitalIndex];
        return _buildHospitalCard(hospital, l10n);
      },
    );
  }

  /// 病院カード1件分
  Widget _buildHospitalCard(Hospital hospital, AppLocalizations l10n) {
    return InkWell(
      onTap: () => _openDetail(hospital),
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 病院アイコン
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.greenLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.local_hospital_outlined,
                color: AppColors.green,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hospital.name,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    hospital.address,
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      // 距離
                      Text(
                        '${hospital.distanceKm.toStringAsFixed(1)}km',
                        style: const TextStyle(fontSize: 11, color: AppColors.green),
                      ),
                      const SizedBox(width: 8),
                      // 営業中バッジ
                      if (hospital.isOpen)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                          decoration: BoxDecoration(
                            color: AppColors.greenLight,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            l10n.hospitalOpen,
                            style: const TextStyle(fontSize: 10, color: AppColors.green),
                          ),
                        ),
                      // 多言語対応バッジ
                      if (hospital.isMultilingual) ...[
                        const SizedBox(width: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEEEDFE),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            l10n.hospitalMultilingual,
                            style: const TextStyle(fontSize: 10, color: AppColors.primary),
                          ),
                        ),
                      ],
                      // 評価
                      if (hospital.rating != null) ...[
                        const SizedBox(width: 8),
                        const Icon(Icons.star, size: 12, color: Colors.amber),
                        Text(
                          '${hospital.rating}',
                          style: const TextStyle(fontSize: 11),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey, size: 18),
          ],
        ),
      ),
    );
  }

  /// リスト内のクライアント広告カード
  Widget _buildClientAdCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFE6F1FB),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF85B7EB), width: 0.5),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
            decoration: BoxDecoration(
              color: const Color(0xFF85B7EB),
              borderRadius: BorderRadius.circular(3),
            ),
            child: const Text(
              'PR',
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'さくらクリニック',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF0C447C),
                  ),
                ),
                Text(
                  '英語・ミャンマー語対応',
                  style: TextStyle(fontSize: 11, color: Color(0xFF185FA5)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 位置情報が拒否された場合の表示
  Widget _buildLocationDeniedView(AppLocalizations l10n) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.location_off, size: 48, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              l10n.hospitalLocationDenied,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.hospitalLocationDeniedDesc,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Geolocator.openAppSettings(),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.green),
              child: Text(
                l10n.hospitalOpenSettings,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 救急119番に電話する
  void _callEmergency(AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(l10n.hospitalEmergencyConfirmTitle),
        content: Text(l10n.hospitalEmergencyConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _launchPhone('119');
            },
            child: Text(
              l10n.hospitalCall,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
