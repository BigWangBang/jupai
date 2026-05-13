import 'package:flutter/cupertino.dart';

class SyncIndicator extends StatelessWidget {
  final int participantCount;
  const SyncIndicator({super.key, required this.participantCount});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF6EE7A0).withOpacity(0.2),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: const Color(0xFF6EE7A0).withOpacity(0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 5, height: 5, decoration: const BoxDecoration(color: Color(0xFF6EE7A0), shape: BoxShape.circle)),
          const SizedBox(width: 6),
          Text('已同步 · $participantCount人', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Color(0xFF6EE7A0))),
        ],
      ),
    );
  }
}
