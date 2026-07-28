import 'package:flutter/material.dart';
import '../widgets/travel_ticket.dart';
import '../i18n/translations.dart';
import '../providers/language_manager.dart';

class TravelPage extends StatefulWidget {
  const TravelPage({super.key});

  @override
  State<TravelPage> createState() => _TravelPageState();
}

class _TravelPageState extends State<TravelPage> {
  String get _lang => LanguageManager.instance.lang;

  String t(String key) => AppTranslations.get(key, _lang);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 顶部栏
            _buildTopBar(),
            // 可滚动内容区
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Banner
                    _buildBanner(),
                    const SizedBox(height: 20),
                    // 我现在
                    _buildSectionTitle(t('now')),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: GestureDetector(
                        onTap: () {
                          // 跳转详情页面（后续实现）
                        },
                        child: TravelTicket(
                          code: t('code_text'),
                          from: t('from_text'),
                          to: t('to_text'),
                          passenger: t('passenger_one'),
                          date: t('date_text'),
                          duration: t('duration_text'),
                          distance: t('distance_text'),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    // 我曾经
                    _buildSectionTitle(t('past')),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: GestureDetector(
                        onTap: () {
                          // 跳转详情页面（后续实现）
                        },
                        child: CompletedTicket(
                          code: t('code_text'),
                          from: t('from_text'),
                          to: t('to_text'),
                          passenger: t('passenger_one'),
                          date: t('date_text'),
                          duration: t('duration_text'),
                          distance: t('distance_text'),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const Image(
            image: AssetImage('images/icon/earth.png'),
            width: 20,
            height: 20,
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: () => _showLanguagePicker(context),
            child: Text(
              _lang.toUpperCase(),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLanguagePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        final languages = [
          {'code': 'cn', 'label': '中文'},
          {'code': 'en', 'label': 'English'},
          {'code': 'fr', 'label': 'Français'},
        ];
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 16),
              const Text(
                '选择语言 / Language',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
              const SizedBox(height: 12),
              ...languages.map(
                (lang) => ListTile(
                  leading: _lang == lang['code']
                      ? const Icon(Icons.check_circle, color: Color(0xFF4CAF50))
                      : const Icon(Icons.circle_outlined),
                  title: Text(
                    lang['label']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontFamily: 'Microsoft YaHei',
                    ),
                  ),
                  onTap: () {
                    LanguageManager.instance.setLang(lang['code']!);
                    setState(() {});
                    Navigator.pop(ctx);
                  },
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: const DecorationImage(
          image: AssetImage('images/icon/头版.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.75),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            '辙旅行迹',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
              letterSpacing: 4,
              fontFamily: 'Microsoft YaHei',
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xFF333333),
          fontFamily: 'Microsoft YaHei',
        ),
      ),
    );
  }
}
