import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';

class ShutterCommand {
  final String roomCode;
  final int timestamp;

  ShutterCommand({required this.roomCode, required this.timestamp});

  static String encode(String roomCode, int timestamp) =>
      'SHUTTER|$roomCode|$timestamp';

  static ShutterCommand? parse(String raw) {
    final parts = raw.split('|');
    if (parts.length != 3 || parts[0] != 'SHUTTER') return null;
    return ShutterCommand(roomCode: parts[1], timestamp: int.tryParse(parts[2]) ?? 0);
  }
}

class UdpMulticastService {
  static const String multicastAddress = '239.255.255.250';
  static const int multicastPort = 8888;

  RawDatagramSocket? _socket;
  final _shutterController = StreamController<ShutterCommand>.broadcast();
  bool _isListening = false;

  Stream<ShutterCommand> get onShutterCommand => _shutterController.stream;

  Future<void> startListening(String roomCode) async {
    if (_isListening) return;
    try {
      _socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, multicastPort,
        reuseAddress: true, reusePort: true);
      _socket!.joinMulticast(InternetAddress(multicastAddress));
      _isListening = true;
      _socket!.listen((event) {
        if (event == RawSocketEvent.read) {
          final dgram = _socket!.receive();
          if (dgram == null) return;
          final raw = String.fromCharCodes(dgram.data);
          final cmd = ShutterCommand.parse(raw.trim());
          if (cmd != null && cmd.roomCode == roomCode) {
            debugPrint('[UdpMulticast] Received SHUTTER for room ${cmd.roomCode}');
            _shutterController.add(cmd);
          }
        }
      });
      debugPrint('[UdpMulticast] Listening on $multicastAddress:$multicastPort');
    } catch (e) {
      debugPrint('[UdpMulticast] Failed to start listening: $e');
    }
  }

  Future<void> stopListening() async {
    _socket?.close();
    _socket = null;
    _isListening = false;
  }

  Future<void> sendShutterCommand(String roomCode) async {
    try {
      final socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
      final data = ShutterCommand.encode(roomCode, DateTime.now().millisecondsSinceEpoch).codeUnits;
      socket.send(data, InternetAddress(multicastAddress), multicastPort);
      socket.close();
      debugPrint('[UdpMulticast] Sent SHUTTER for room $roomCode');
    } catch (e) {
      debugPrint('[UdpMulticast] Failed to send: $e');
    }
  }

  void dispose() {
    stopListening();
    _shutterController.close();
  }
}