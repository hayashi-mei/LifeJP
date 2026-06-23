import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../home/home_screen.dart';

/// 言語選択画面
/// アプリ起動時に最初に表示される画面
class LanguageScreen extends StatelessWidget {
  // 言語を切り替えるための関数を親（app.dart）から受け取る
  final void Function(Locale) onLocaleChange;
  // ホーム画面の設定から開いた場合は true（選択後に前の画面へ戻る）
  final bool isFromSettings;

  const LanguageScreen({
    super.key,
    required this.onLocaleChange,
    this.isFromSettings = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              // タイトル
              const Text(
                'Select Language',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '言語を選んでください',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 40),

              // 言語選択ボタンを並べる
              _buildLanguageButton(
                context: context,
                flag: '🇲🇲',
                name: 'ဗမာစာ (မြန်မာ)',
                locale: const Locale('my'),
              ),
              const SizedBox(height: 12),
              _buildLanguageButton(
                context: context,
                flag: '🇯🇵',
                name: '日本語',
                locale: const Locale('ja'),
              ),
              const SizedBox(height: 12),
              _buildLanguageButton(
                context: context,
                flag: '🇬🇧',
                name: 'English',
                locale: const Locale('en'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 言語選択ボタン1つ分のウィジェットを作る関数
  Widget _buildLanguageButton({
    required BuildContext context,
    required String flag,
    required String name,
    required Locale locale,
  }) {
    return InkWell(
      // ボタンが押されたときの処理
      onTap: () {
        // 1. 親に言語変更を伝える
        onLocaleChange(locale);

        if (isFromSettings) {
          // 設定から開いた場合はホーム画面に戻る
          Navigator.of(context).pop();
        } else {
          // 初回起動時はホーム画面（サービス選択画面）に遷移する
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => HomeScreen(onLocaleChange: onLocaleChange),
            ),
          );
        }
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white24),
        ),
        child: Row(
          children: [
            Text(flag, style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 12),
            Text(
              name,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
