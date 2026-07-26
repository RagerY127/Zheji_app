import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';
import 'travel_page.dart';
import 'explore_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    TravelPage(),
    ExplorePage(),
    SizedBox.shrink(), // 占位：添加按钮
    SizedBox.shrink(), // 占位：市集
    SizedBox.shrink(), // 占位：我的
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
