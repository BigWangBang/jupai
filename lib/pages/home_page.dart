import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../services/permission_service.dart';
import '../services/room_service.dart';
import '../services/nsd_service.dart';
import 'room_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              _buildHeader(),
              const SizedBox(height: 24),
              _buildHeroCard(context),
              const SizedBox(height: 24),
              _buildRecentRooms(),
              const Spacer(),
              _buildTabBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        RichText(
          text: const TextSpan(
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: CupertinoColors.label),
            children: [
              TextSpan(text: '聚'),
              TextSpan(text: '拍', style: TextStyle(color: CupertinoColors.activeOrange)),
            ],
          ),
        ),
        Row(
          children: [
            _buildIconBtn(CupertinoIcons.search),
            const SizedBox(width: 12),
            _buildIconBtn(CupertinoIcons.slider_horizontal_3),
          ],
        ),
      ],
    );
  }

  Widget _buildIconBtn(IconData icon) {
    return Container(
      width: 38, height: 38,
      decoration: BoxDecoration(
        border: Border.all(color: CupertinoColors.systemGrey5),
        borderRadius: BorderRadius.circular(10),
        color: CupertinoColors.white,
      ),
      child: Icon(icon, size: 18, color: CupertinoColors.systemGrey),
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: CupertinoColors.systemGrey5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '创建或加入合拍',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w400, letterSpacing: -0.02),
          ),
          const SizedBox(height: 8),
          const Text(
            '发起一个房间邀请朋友，或输入房间码加入别人的合拍',
            style: TextStyle(fontSize: 13, color: CupertinoColors.systemGrey),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _buildActionCard(
                context,
                icon: CupertinoIcons.add,
                title: '发起合拍',
                subtitle: '邀请好友加入',
                isPrimary: true,
                onTap: () => _handleCreateRoom(context),
              )),
              const SizedBox(width: 12),
              Expanded(child: _buildActionCard(
                context,
                icon: CupertinoIcons.barcode_viewfinder,
                title: '加入合拍',
                subtitle: '输入房间码',
                isPrimary: false,
                onTap: () => _handleJoinRoom(context),
              )),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isPrimary,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isPrimary ? CupertinoColors.activeOrange : CupertinoColors.systemGrey6,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: isPrimary ? CupertinoColors.white.withOpacity(0.2) : CupertinoColors.activeOrange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: isPrimary ? CupertinoColors.white : CupertinoColors.activeOrange),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isPrimary ? CupertinoColors.white : CupertinoColors.label),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(fontSize: 11, color: isPrimary ? CupertinoColors.white.withOpacity(0.8) : CupertinoColors.systemGrey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentRooms() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '最近合拍',
          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 0.08, color: CupertinoColors.systemGrey),
        ),
        const SizedBox(height: 12),
        _buildRecentItem('婚', '小美 & 阿强的婚礼', '4人 · 今天 14:32', const Color(0xFFFF6B6B)),
        const SizedBox(height: 10),
        _buildRecentItem('生', '阿珂生日派对', '6人 · 5月8日', const Color(0xFF4ECDC4)),
        const SizedBox(height: 10),
        _buildRecentItem('团', '部门团建合影', '12人 · 4月30日', const Color(0xFF45B7D1)),
      ],
    );
  }

  Widget _buildRecentItem(String emoji, String title, String subtitle, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: CupertinoColors.systemGrey5),
      ),
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(child: Text(emoji, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: CupertinoColors.white))),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                Text(subtitle, style: const TextStyle(fontSize: 12, color: CupertinoColors.systemGrey)),
              ],
            ),
          ),
          const Icon(CupertinoIcons.chevron_right, size: 16, color: CupertinoColors.systemGrey),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
      decoration: const BoxDecoration(
        color: CupertinoColors.white,
        border: Border(top: BorderSide(color: CupertinoColors.systemGrey5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildTabItem(CupertinoIcons.house_fill, '首页', true),
          _buildTabItem(CupertinoIcons.square_grid_2x2, '相册', false),
          _buildTabItem(CupertinoIcons.settings, '设置', false),
        ],
      ),
    );
  }

  Widget _buildTabItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 22, color: isActive ? CupertinoColors.activeOrange : CupertinoColors.systemGrey),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: isActive ? CupertinoColors.activeOrange : CupertinoColors.systemGrey)),
      ],
    );
  }

  void _handleCreateRoom(BuildContext context) async {
    final permissionService = context.read<PermissionService>();
    final permissions = await permissionService.requestAllPermissions();
    if (!permissions['camera']!) {
      _showPermissionDialog(context, '相机权限');
      return;
    }

    if (!context.mounted) return;
    final roomService = context.read<RoomService>();
    final code = RoomService.generateRoomCode();
    await roomService.createRoom(code);
    Navigator.of(context).push(CupertinoPageRoute(builder: (_) => const RoomPage()));
  }

  void _handleJoinRoom(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: const Text('加入合拍'),
        content: const Padding(
          padding: EdgeInsets.only(top: 12),
          child: Text('请输入6位房间码'),
        ),
        actions: [
          CupertinoDialogAction(isDestructiveAction: true, onPressed: () => Navigator.pop(ctx), child: const Text('取消')),
          CupertinoDialogAction(onPressed: () => Navigator.pop(ctx), child: const Text('确定')),
        ],
      ),
    );
  }

  void _showPermissionDialog(BuildContext context, String permission) {
    showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: const Text('权限申请'),
        content: Text('需要$permission才能继续'),
        actions: [
          CupertinoDialogAction(onPressed: () => Navigator.pop(ctx), child: const Text('确定')),
        ],
      ),
    );
  }
}
