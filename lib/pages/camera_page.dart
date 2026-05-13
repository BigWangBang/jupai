import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:camera/camera.dart';
import 'package:provider/provider.dart';
import '../services/camera_service.dart';
import '../services/room_service.dart';
import '../services/udp_multicast_service.dart';
import '../widgets/sync_indicator.dart';
import '../widgets/participant_tile.dart';
import '../widgets/shutter_button.dart';
import '../models/room.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> with WidgetsBindingObserver {
  StreamSubscription? _shutterSubscription;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initCamera();
    _listenForShutterCommands();
  }

  Future<void> _initCamera() async {
    final cameraService = context.read<CameraService>();
    await cameraService.initialize();
  }

  void _listenForShutterCommands() {
    final udpService = context.read<UdpMulticastService>();
    final cameraService = context.read<CameraService>();
    final roomService = context.read<RoomService>();
    final roomCode = roomService.currentRoom?.code ?? '';

    _shutterSubscription = udpService.onShutterCommand.listen((cmd) {
      if (cmd.roomCode == roomCode) {
        cameraService.takePicture();
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final cameraService = context.read<CameraService>();
    if (state == AppLifecycleState.inactive) {
      cameraService.disposeCamera();
    } else if (state == AppLifecycleState.resumed) {
      cameraService.initialize();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _shutterSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.black,
      child: Consumer<CameraService>(
        builder: (context, cameraService, _) {
          return Stack(
            fit: StackFit.expand,
            children: [
              // Camera preview
              if (cameraService.isInitialized && cameraService.controller != null)
                CameraPreview(cameraService.controller!)
              else
                const Center(child: CupertinoActivityIndicator()),

              // Grid overlay
              _buildGridOverlay(),

              // Frame guides
              _buildFrameGuides(),

              // Top HUD
              Positioned(top: 60, left: 24, right: 24, child: _buildTopHud()),

              // Participant strip
              Positioned(bottom: 160, left: 0, right: 0, child: _buildParticipantStrip()),

              // Bottom controls
              Positioned(bottom: 0, left: 0, right: 0, child: _buildBottomControls(cameraService)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildGridOverlay() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft, end: Alignment.bottomRight,
          colors: [const Color(0xFF1A1A2E), const Color(0xFF16213E), const Color(0xFF0F3460)],
        ),
      ),
      child: IgnorePointer(
        child: Container(
          decoration: BoxDecoration(
            color: CupertinoColors.white.withOpacity(0.06),
            backgroundBlendMode: BlendMode.srcOver,
          ),
          child: CustomPaint(
            painter: _GridPainter(),
            size: Size.infinite,
          ),
        ),
      ),
    );
  }

  Widget _buildFrameGuides() {
    return Positioned(
      top: 60, left: 24, right: 24, bottom: 140,
      child: IgnorePointer(
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: CupertinoColors.white.withOpacity(0.2), width: 1.5),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }

  Widget _buildTopHud() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildHudButton(CupertinoIcons.sidebar_left),
        const SyncIndicator(participantCount: 3),
        _buildHudButton(CupertinoIcons.arrow_2_circlepath),
      ],
    );
  }

  Widget _buildHudButton(IconData icon) {
    return Container(
      width: 44, height: 44,
      decoration: BoxDecoration(
        color: CupertinoColors.white.withOpacity(0.1),
        shape: BoxShape.circle,
        border: Border.all(color: CupertinoColors.white.withOpacity(0.15)),
      ),
      child: Icon(icon, size: 18, color: CupertinoColors.white),
    );
  }

  Widget _buildParticipantStrip() {
    final colors = [const Color(0xFFFF6B6B), const Color(0xFF4ECDC4), const Color(0xFF45B7D1)];
    final names = ['晓文', '阿珂', '老王'];
    final initials = ['晓', '阿', '王'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (i) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: ParticipantTile(initial: initials[i], name: names[i], color: colors[i]),
      )),
    );
  }

  Widget _buildBottomControls(CameraService cameraService) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: [CupertinoColors.transparent, CupertinoColors.black],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildControlButton(CupertinoIcons.camera),
          ShutterButton(
            onPressed: () async {
              final roomService = context.read<RoomService>();
              final udpService = context.read<UdpMulticastService>();
              final roomCode = roomService.currentRoom?.code ?? '';
              if (roomService.currentRoom?.role == RoomRole.host) {
                await udpService.sendShutterCommand(roomCode);
              }
              await cameraService.takePicture();
            },
          ),
          _buildControlButton(CupertinoIcons.photo_on_rectangle),
        ],
      ),
    );
  }

  Widget _buildControlButton(IconData icon) {
    return Container(
      width: 48, height: 48,
      decoration: BoxDecoration(
        color: CupertinoColors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: CupertinoColors.white.withOpacity(0.15)),
      ),
      child: Icon(icon, size: 20, color: CupertinoColors.white),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = CupertinoColors.white.withOpacity(0.06)
      ..strokeWidth = 1;

    final cellW = size.width / 3;
    final cellH = size.height / 3;

    for (int i = 1; i < 3; i++) {
      canvas.drawLine(Offset(cellW * i, 0), Offset(cellW * i, size.height), paint);
      canvas.drawLine(Offset(0, cellH * i), Offset(size.width, cellH * i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
