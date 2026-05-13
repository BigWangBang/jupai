import 'package:flutter/cupertino.dart';
import 'pages/home_page.dart';
import 'pages/gallery_page.dart';
import 'pages/settings_page.dart';

class JupaiApp extends StatelessWidget {
  const JupaiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: '聚拍',
      theme: CupertinoThemeData(
        primaryColor: CupertinoColors.activeOrange,
        brightness: Brightness.light,
      ),
      home: _MainTabScaffold(),
    );
  }
}

class _MainTabScaffold extends StatelessWidget {
  const _MainTabScaffold();

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        backgroundColor: CupertinoColors.white,
        activeColor: CupertinoColors.activeOrange,
        inactiveColor: CupertinoColors.systemGrey,
        items: const [
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.house_fill), label: '首页'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.square_grid_2x2), label: '相册'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.settings), label: '设置'),
        ],
      ),
      tabBuilder: (context, index) {
        switch (index) {
          case 0: return const HomePage();
          case 1: return const GalleryPage();
          case 2: return const SettingsPage();
          default: return const HomePage();
        }
      },
    );
  }
}
