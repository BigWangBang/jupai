import 'package:flutter/cupertino.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text('相册'),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(CupertinoIcons.photo_on_rectangle, size: 64, color: CupertinoColors.systemGrey3),
            SizedBox(height: 16),
            Text('暂无照片', style: TextStyle(color: CupertinoColors.systemGrey, fontSize: 16)),
            SizedBox(height: 8),
            Text('拍完的照片会出现在这里', style: TextStyle(color: CupertinoColors.systemGrey3, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
