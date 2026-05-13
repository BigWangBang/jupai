import 'package:flutter/cupertino.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('设置'),
      ),
      child: SafeArea(
        child: ListView(
          children: [
            const SizedBox(height: 20),
            CupertinoListSection.insetGrouped(
              header: const Text('网络'),
              children: [
                CupertinoListTile(
                  leading: const Icon(CupertinoIcons.wifi, color: CupertinoColors.activeOrange),
                  title: const Text('当前网络'),
                  additionalInfo: const Text('未连接'),
                ),
                CupertinoListTile(
                  leading: const Icon(CupertinoIcons.globe, color: CupertinoColors.activeOrange),
                  title: const Text('房间发现'),
                  additionalInfo: const Text('NSD'),
                ),
              ],
            ),
            CupertinoListSection.insetGrouped(
              header: const Text('关于'),
              children: [
                const CupertinoListTile(
                  leading: Icon(CupertinoIcons.info, color: CupertinoColors.activeOrange),
                  title: Text('版本'),
                  additionalInfo: Text('1.0.0'),
                ),
                CupertinoListTile(
                  leading: const Icon(CupertinoIcons.doc_text, color: CupertinoColors.activeOrange),
                  title: const Text('使用说明'),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
