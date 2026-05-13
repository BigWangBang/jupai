import 'package:flutter/cupertino.dart';

class ParticipantTile extends StatelessWidget {
  final String initial;
  final String name;
  final Color color;
  const ParticipantTile({super.key, required this.initial, required this.name, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(child: Text(initial, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: CupertinoColors.white))),
        ),
        const SizedBox(height: 4),
        Text(name, style: const TextStyle(fontSize: 9, color: CupertinoColors.white)),
      ],
    );
  }
}
