import 'package:flutter/cupertino.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text('Gallery'),
      ),
      child: Center(child: Text('Gallery')),
    );
  }
}
