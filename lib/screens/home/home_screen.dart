import 'package:flutter/material.dart';
import 'package:lifejp_app/l10n/app_localizations.dart';
import '../../constants/app_colors.dart';
import '../../features/house_simulation/screens/house_simulation_screen.dart';
import '../../features/car_simulation/screens/car_simulation_screen.dart';
import '../salary/salary_screen.dart';
import '../visa/visa_list_screen.dart';
import '../hospital/hospital_screen.dart';
import '../../widgets/ad_banner_widget.dart';
import '../language/language_screen.dart';

/// サービス選択画面（ホーム画面）
/// 言語選択の次に表示される、3つのサービスを選ぶ画面
class HomeScreen extends StatelessWidget {
  // 言語変更用のコールバック（app.dart から渡される）
  final void Function(Locale) onLocaleChange;

  const HomeScreen({super.key, required this.onLocaleChange});

  @override
  Widget build(BuildContext context) {
    // 現在選ばれている言語の翻訳データを取得する
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false, // 戻るボタンを非表示（最初の画面のため）
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.appName, style: const TextStyle(fontSize: 11, color: Colors.white70)),
            Text(
              l10n.whatWouldYouLikeToDo,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        // 言語設定画面へ移動するボタン
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            tooltip: '言語設定',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => LanguageScreen(
                    onLocaleChange: onLocaleChange,
                    isFromSettings: true,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildServiceCard(
              context: context,
              icon: Icons.badge_outlined,
              iconColor: AppColors.primary,
              title: l10n.visaChecker,
              subtitle: l10n.visaCheckerDesc,
              destination: const VisaListScreen(),
            ),
            const SizedBox(height: 12),
            _buildServiceCard(
              context: context,
              icon: Icons.local_hospital_outlined,
              iconColor: AppColors.green,
              title: l10n.hospitalGuide,
              subtitle: l10n.hospitalGuideDesc,
              destination: const HospitalScreen(),
            ),
            const SizedBox(height: 12),
            _buildServiceCard(
              context: context,
              icon: Icons.calculate_outlined,
              iconColor: AppColors.amber,
              title: l10n.salaryCalculator,
              subtitle: l10n.salaryCalculatorDesc,
              destination: const SalaryScreen(),
            ),
            const SizedBox(height: 12),
            _buildServiceCard(
              context: context,
              icon: Icons.home_work_outlined,
              iconColor: const Color(0xFF2B6CB0),
              title: l10n.houseSim,
              subtitle: l10n.houseSimSub,
              destination: const HouseSimulationScreen(),
            ),
            const SizedBox(height: 12),
            _buildServiceCard(
              context: context,
              icon: Icons.directions_car_outlined,
              iconColor: const Color(0xFF00838F),
              title: l10n.carSim,
              subtitle: l10n.carSimSub,
              destination: const CarSimulationScreen(),
            ),
          ],
        ),
      ),
      // 画面下部にGoogle AdMob広告を固定表示
      bottomNavigationBar: const AdBannerWidget(),
    );
  }

  /// サービス選択カード1つ分のウィジェットを作る関数
  Widget _buildServiceCard({
    required BuildContext context,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required Widget destination,
  }) {
    return InkWell(
      onTap: () {
        // タップされたサービス画面に遷移する（こちらはpushで戻れるようにする）
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => destination),
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F7F5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE5E4DF)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: iconColor, size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
