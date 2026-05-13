import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:nsd/nsd.dart' as nsd;
import '../models/room.dart';
import '../models/participant.dart';
import 'nsd_service.dart';
import 'udp_multicast_service.dart';

class RoomService extends ChangeNotifier {
  final NsdService _nsdService;
  final UdpMulticastService _udpService;

  Room? _currentRoom;
  StreamSubscription? _nsdSubscription;
  StreamSubscription? _shutterSubscription;
  final Map<String, Participant> _participants = {};

  Room? get currentRoom => _currentRoom;
  List<Participant> get participants => _participants.values.toList();

  RoomService(this._nsdService, this._udpService);

  static String generateRoomCode() {
    final rng = DateTime.now().millisecondsSinceEpoch % 900000;
    return (rng + 100000).toString();
  }

  Future<void> createRoom(String code) async {
    _currentRoom = Room(
      code: code,
      nsdServiceName: NsdService.serviceNameForCode(code),
      role: RoomRole.host,
      participants: [],
    );
    await _nsdService.registerRoom(code, null);
    await _udpService.startListening(code);
    _setupNsdListener();
    _setupShutterListener();
    notifyListeners();
    debugPrint('[RoomService] Created room $code');
  }

  Future<void> joinRoom(String code, nsd.Service? serviceInfo) async {
    _currentRoom = Room(
      code: code,
      nsdServiceName: NsdService.serviceNameForCode(code),
      role: RoomRole.member,
      participants: [],
      hostAddress: serviceInfo?.host,
    );
    await _udpService.startListening(code);
    _setupShutterListener();
    notifyListeners();
    debugPrint('[RoomService] Joined room $code');
  }

  void _setupNsdListener() {
    _nsdSubscription = _nsdService.discoveredServices.listen((services) {
      for (final entry in services.entries) {
        final roomCode = _nsdService.extractRoomCode(entry.key);
        if (roomCode == _currentRoom?.code) {
          _updateParticipantOnline(entry.key, true);
        }
      }
    });
  }

  void _setupShutterListener() {
    _shutterSubscription = _udpService.onShutterCommand.listen((cmd) {
      debugPrint('[RoomService] Shutter received for room ${cmd.roomCode}');
    });
  }

  void _updateParticipantOnline(String serviceName, bool online) {
    final code = _nsdService.extractRoomCode(serviceName);
    if (code == _currentRoom?.code) {
      notifyListeners();
    }
  }

  Future<void> leaveRoom() async {
    _nsdSubscription?.cancel();
    _shutterSubscription?.cancel();
    if (_currentRoom?.role == RoomRole.host) {
      await _nsdService.unregisterRoom();
    }
    await _udpService.stopListening();
    _currentRoom = null;
    _participants.clear();
    notifyListeners();
    debugPrint('[RoomService] Left room');
  }

  @override
  void dispose() {
    leaveRoom();
    super.dispose();
  }
}