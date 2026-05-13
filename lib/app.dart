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
      home: HomePage(),
    );
  }
}
