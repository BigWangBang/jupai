import 'dart:async';
import 'package:nsd/nsd.dart' as nsd;
import 'package:flutter/foundation.dart';
import 'dart:typed_data';

class NsdService {
  static String serviceNameForCode(String code) => 'jupai_room_$code';

  nsd.Registration? _registration;
  nsd.Discovery? _discovery;
  final _discoveredServices = <String, nsd.Service>{};
  final _serviceController = StreamController<Map<String, nsd.Service>>.broadcast();
  String? _registeredServiceName;

  Stream<Map<String, nsd.Service>> get discoveredServices => _serviceController.stream;

  Future<void> registerRoom(String roomCode, String? hostAddress) async {
    final serviceName = serviceNameForCode(roomCode);
    final service = nsd.Service(
      name: serviceName,
      type: '_jupai._tcp.',
      port: 8888,
      txt: {
        'roomCode': Uint8List.fromList(roomCode.codeUnits),
        if (hostAddress != null) 'host': Uint8List.fromList(hostAddress.codeUnits),
      },
    );
    _registration = await nsd.register(service);
    _registeredServiceName = serviceName;
    debugPrint('[NsdService] Registered room $roomCode as $serviceName');
  }

  Future<void> unregisterRoom() async {
    if (_registration != null) {
      await nsd.unregister(_registration!);
      _registration = null;
    }
    _registeredServiceName = null;
  }

  Future<void> startDiscovery() async {
    _discovery = await nsd.startDiscovery('_jupai._tcp.');
    _discovery!.addServiceListener((service, status) {
      final name = service.name;
      if (name == null || !name.startsWith('jupai_room_')) return;
      if (status == nsd.ServiceStatus.found) {
        _discoveredServices[name] = service;
      } else if (status == nsd.ServiceStatus.lost) {
        _discoveredServices.remove(name);
      }
      _serviceController.add(Map<String, nsd.Service>.from(_discoveredServices));
    });
    debugPrint('[NsdService] Started discovery');
  }

  Future<void> stopDiscovery() async {
    if (_discovery != null) {
      await nsd.stopDiscovery(_discovery!);
      _discovery = null;
      _discoveredServices.clear();
    }
  }

  String? extractRoomCode(String serviceName) {
    if (!serviceName.startsWith('jupai_room_')) return null;
    return serviceName.replaceFirst('jupai_room_', '');
  }

  void dispose() {
    unregisterRoom();
    stopDiscovery();
    _serviceController.close();
  }
}
