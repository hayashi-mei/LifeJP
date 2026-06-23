import 'package:flutter/material.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../constants/app_colors.dart';
import '../../models/hospital_model.dart';
import '../../widgets/ad_banner_widget.dart';
import '../../widgets/client_banner_widget.dart';
import '../../widgets/common_app_bar.dart';

/// 病院詳細画面
class HospitalDetailScreen extends StatelessWidget {
  final Hospital hospital;

  const HospitalDetailScreen({super.key, required this.hospital});

  /// 電話アプリを開く
  Future<void> _launchPhone(String phoneNumber) async {
    final uri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  /// Google Mapsアプリで病院の場所を開く
  Future<void> _openInMaps() async {
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${hospital.latitude},${hospital.longitude}',
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CommonAppBar(
        subtitle: l10n.hospitalGuide,
        title: hospital.name,
        backgroundColor: AppColors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // クライアント広告バナー
            const ClientBannerWidget(
              text: '多言語対応 さくらクリニック',
              backgroundColor: Color(0xFFE1F5EE),
              borderColor: Color(0xFF5DCAA5),
              textColor: Color(0xFF085041),
            ),
            const SizedBox(height: 16),

            // 病院名・評価
            Text(
              hospital.name,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            if (hospital.rating != null)
              Row(
                children: [
                  const Icon(Icons.star, size: 16, color: Colors.amber),
                  const SizedBox(width: 4),
                  Text('${hospital.rating}', style: const TextStyle(fontSize: 13)),
                ],
              ),
            const SizedBox(height: 16),

            // 基本情報カード
            _buildInfoCard(
              l10n: l10n,
              children: [
                _buildInfoRow(Icons.location_on_outlined, hospital.address),
                if (hospital.phoneNumber != null)
                  _buildInfoRow(Icons.phone_outlined, hospital.phoneNumber!),
                _buildInfoRow(
                  hospital.isOpen ? Icons.check_circle_outline : Icons.cancel_outlined,
                  hospital.isOpen ? l10n.hospitalCurrentlyOpen : l10n.hospitalCurrentlyClosed,
                  color: hospital.isOpen ? AppColors.green : Colors.red.shade400,
                ),
                _buildInfoRow(
                  Icons.directions_walk_outlined,
                  l10n.hospitalDistanceFromHere(
                    hospital.distanceKm.toStringAsFixed(1),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 電話ボタン
            if (hospital.phoneNumber != null)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _launchPhone(hospital.phoneNumber!),
                  icon: const Icon(Icons.phone, color: Colors.white),
                  label: Text(
                    l10n.hospitalCall,
                    style: const TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.green,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 12),

            // Googleマップで開くボタン
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _openInMaps,
                icon: const Icon(Icons.map_outlined, color: AppColors.green),
                label: Text(
                  l10n.hospitalMap,
                  style: const TextStyle(color: AppColors.green),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.green),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 免責表示
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                l10n.hospitalDisclaimer,
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AdBannerWidget(),
    );
  }

  /// 情報カード（枠付きのリスト）
  Widget _buildInfoCard({
    required AppLocalizations l10n,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F5),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(children: children),
    );
  }

  /// 情報1行分（アイコン＋テキスト）
  Widget _buildInfoRow(IconData icon, String text, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color ?? Colors.grey.shade600),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 13, color: color ?? Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
