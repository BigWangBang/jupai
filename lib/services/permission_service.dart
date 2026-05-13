import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/foundation.dart';

class PermissionService {
  Future<bool> requestCamera() async {
    final status = await Permission.camera.request();
    final granted = status.isGranted;
    debugPrint('[PermissionService] Camera: $granted');
    return granted;
  }

  Future<bool> requestPhotos() async {
    final status = await Permission.photos.request();
    final granted = status.isGranted || status.isLimited;
    debugPrint('[PermissionService] Photos: $granted');
    return granted;
  }

  Future<bool> requestLocalNetwork() async {
    // Local network permission is handled via Info.plist on iOS
    // permission_handler doesn't expose localNetwork on iOS
    // Return true and let the system handle it
    debugPrint('[PermissionService] LocalNetwork: granted via Info.plist');
    return true;
  }

  Future<Map<String, bool>> requestAllPermissions() async {
    final camera = await requestCamera();
    final photos = await requestPhotos();
    final localNetwork = await requestLocalNetwork();
    return {'camera': camera, 'photos': photos, 'localNetwork': localNetwork};
  }

  Future<bool> hasAllPermissions() async {
    return await Permission.camera.isGranted &&
        (await Permission.photos.isGranted || await Permission.photos.isLimited);
  }
}
