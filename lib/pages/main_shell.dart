import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';
import '../i18n/translations.dart';
import '../providers/language_manager.dart';
import 'travel_page.dart';
import 'explore_page.dart';
import 'import_page.dart';
import 'create_trip_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> with TickerProviderStateMixin {
  String get _lang => LanguageManager.instance.lang;
  int _selectedIndex = 0;
  int _prevIndex = 0;
  bool _showActions = false;
  bool _hasSwitched = false;
  AnimationController? _animController;
  Animation<double>? _scaleAnim;
  Animation<double>? _fadeAnim;
  AnimationController? _pageController;
  Animation<double>? _pageFade;

  final List<Widget> _pages = const [
    TravelPage(),
    ExplorePage(),
    SizedBox.shrink(),
    SizedBox.shrink(),
    SizedBox.shrink(),
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleAnim = TweenSequence<double>(
      [
        TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.3), weight: 60),
        TweenSequenceItem(tween: Tween(begin: 1.3, end: 1.0), weight: 40),
      ],
    ).animate(CurvedAnimation(parent: _animController!, curve: Curves.easeOut));
    _fadeAnim = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _animController!, curve: Curves.easeOut));

    _pageController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _pageFade = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _pageController!, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _animController?.dispose();
    _pageController?.dispose();
    super.dispose();
  }

  void _toggleActions() {
    if (_showActions) {
      _animController?.reverse();
      setState(() => _showActions = false);
    } else {
      setState(() => _showActions = true);
      _animController?.forward();
    }
  }

  void _dismissActions() {
    if (_showActions) {
      _animController?.reverse();
      setState(() => _showActions = false);
    }
  }

  void _onImport() {
    _dismissActions();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ImportPage()),
    );
  }

  void _onCreate() {
    _dismissActions();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CreateTripPage()),
    );
  }

  void _switchPage(int index) {
    if (index == _selectedIndex) return;
    _prevIndex = _selectedIndex;
    _hasSwitched = true;
    setState(() => _selectedIndex = index);
    _pageController?.reset();
    _pageController?.forward();
  }

  @override
  Widget build(BuildContext context) {
    final direction = _selectedIndex > _prevIndex ? 1.0 : -1.0;

    return Scaffold(
      body: Stack(
        children: [
          // 首次加载：直接显示当前页面，无动画
          if (!_hasSwitched) Positioned.fill(child: _pages[_selectedIndex]),
          // 切换动画：旧页面滑出
          if (_hasSwitched &&
              _pageController != null &&
              _pageController!.value > 0)
            Positioned.fill(
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: Offset.zero,
                  end: Offset(-direction * 0.3, 0),
                ).animate(_pageController!),
                child: FadeTransition(
                  opacity: Tween<double>(
                    begin: 1.0,
                    end: 0.0,
                  ).animate(_pageController!),
                  child: _pages[_prevIndex],
                ),
              ),
            ),
          // 切换动画：新页面滑入（首次加载时不显示动画）
          if (_hasSwitched)
            Positioned.fill(
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: Offset(direction, 0),
                  end: Offset.zero,
                ).animate(_pageController!),
                child: FadeTransition(
                  opacity: _pageFade!,
                  child: _pages[_selectedIndex],
                ),
              ),
            ),
          if (_showActions)
            Positioned.fill(
              child: GestureDetector(
                onTap: _dismissActions,
                behavior: HitTestBehavior.opaque,
                child: Container(color: Colors.black.withValues(alpha: 0.4)),
              ),
            ),
          if (_showActions)
            Positioned(
              bottom: 80,
              left: 0,
              right: 0,
              child: Center(
                child: FadeTransition(
                  opacity: _fadeAnim!,
                  child: ScaleTransition(
                    scale: _scaleAnim!,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildActionCard(
                          AppTranslations.get('import_trip', _lang),
                          _onImport,
                        ),
                        const SizedBox(height: 12),
                        _buildActionCard(
                          AppTranslations.get('create_trip', _lang),
                          _onCreate,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          _dismissActions();
          _switchPage(index);
        },
        onAddTap: _toggleActions,
      ),
    );
  }

  Widget _buildActionCard(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF333333),
              fontFamily: 'SimHei',
            ),
          ),
        ),
      ),
    );
  }
}
