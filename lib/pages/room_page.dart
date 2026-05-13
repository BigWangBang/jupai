import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../services/room_service.dart';
import '../models/room.dart';
import 'camera_page.dart';

class RoomPage extends StatelessWidget {
  const RoomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: Consumer<RoomService>(
        builder: (context, roomService, _) {
          final room = roomService.currentRoom;
          final participants = roomService.participants;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  _buildNavBack(context),
                  const SizedBox(height: 8),
                  _buildRoomCode(room?.code ?? '------'),
                  const SizedBox(height: 16),
                  _buildShareRow(room?.code ?? ''),
                  const SizedBox(height: 20),
                  _buildWaitingBadge(participants.length),
                  const SizedBox(height: 20),
                  _buildParticipantsLabel(),
                  const SizedBox(height: 14),
                  _buildParticipantsGrid(participants),
                  const Spacer(),
                  _buildShutterButton(context, roomService),
                  const Text('人齐了？点此拍摄', style: TextStyle(fontSize: 12, color: CupertinoColors.systemGrey)),
                  const SizedBox(height: 34),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNavBack(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 12),
      child: Row(
        children: [
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () => Navigator.pop(context),
            child: Container(
              width: 34, height: 34,
              decoration: BoxDecoration(
                border: Border.all(color: CupertinoColors.systemGrey5),
                borderRadius: BorderRadius.circular(10),
                color: CupertinoColors.white,
              ),
              child: const Icon(CupertinoIcons.back, size: 16, color: CupertinoColors.systemGrey),
            ),
          ),
          const SizedBox(width: 12),
          const Text('合拍房间', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildRoomCode(String code) {
    final display = code.replaceAllMapped(RegExp(r'.{1}'), (m) => '${m.group(0)} ').trim();
    return Column(
      children: [
        const Text('房间码', style: TextStyle(fontSize: 12, color: CupertinoColors.systemGrey, letterSpacing: 0.04)),
        const SizedBox(height: 10),
        Text(display, style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w600, letterSpacing: 0.15)),
      ],
    );
  }

  Widget _buildShareRow(String code) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: CupertinoColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: CupertinoColors.systemGrey5),
            ),
            child: Text(
              'jupai.app/join/$code',
              style: const TextStyle(fontSize: 12, color: CupertinoColors.systemGrey),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        const SizedBox(width: 10),
        CupertinoButton(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          color: CupertinoColors.activeOrange,
          borderRadius: BorderRadius.circular(12),
          onPressed: () {},
          child: const Row(
            children: [
              Icon(CupertinoIcons.share, size: 14, color: CupertinoColors.white),
              SizedBox(width: 6),
              Text('分享', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: CupertinoColors.white)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWaitingBadge(int count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: CupertinoColors.activeOrange.withOpacity(0.1),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: CupertinoColors.activeOrange.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6, height: 6,
            decoration: BoxDecoration(
              color: CupertinoColors.activeOrange,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            '等待好友加入… 已到 $count/10 人',
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: CupertinoColors.activeOrange),
          ),
        ],
      ),
    );
  }

  Widget _buildParticipantsLabel() {
    return const Align(
      alignment: Alignment.centerLeft,
      child: Text('参与者', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 0.08, color: CupertinoColors.systemGrey)),
    );
  }

  Widget _buildParticipantsGrid(List participants) {
    final colors = [
      const Color(0xFFFF6B6B),
      const Color(0xFF4ECDC4),
      const Color(0xFF45B7D1),
      const Color(0xFFFFE66D),
    ];
    final names = ['晓文', '阿珂', '老王', '待加入'];
    final initials = ['晓', '阿', '王', ''];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4, crossAxisSpacing: 12, mainAxisSpacing: 14,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        final isOnline = index < participants.length;
        return Column(
          children: [
            Container(
              width: 60, height: 60,
              decoration: BoxDecoration(
                color: isOnline ? colors[index % colors.length] : CupertinoColors.systemGrey5,
                borderRadius: BorderRadius.circular(16),
              ),
              child: isOnline
                  ? Center(child: Text(initials[index], style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: CupertinoColors.white)))
                  : const Icon(CupertinoIcons.person_add, size: 20, color: CupertinoColors.systemGrey),
            ),
            const SizedBox(height: 6),
            Text(names[index], style: const TextStyle(fontSize: 11, color: CupertinoColors.systemGrey)),
          ],
        );
      },
    );
  }

  Widget _buildShutterButton(BuildContext context, RoomService roomService) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(CupertinoPageRoute(builder: (_) => const CameraPage()));
      },
      child: Container(
        width: 72, height: 72,
        decoration: BoxDecoration(
          color: CupertinoColors.activeOrange,
          shape: BoxShape.circle,
          border: Border.all(color: CupertinoColors.white, width: 4),
          boxShadow: [BoxShadow(color: CupertinoColors.activeOrange.withOpacity(0.4), blurRadius: 0, spreadRadius: 3)],
        ),
        child: const Icon(CupertinoIcons.camera, size: 28, color: CupertinoColors.white),
      ),
    );
  }
}
