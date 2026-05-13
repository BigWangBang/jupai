import 'dart:async';
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';

class CameraService extends ChangeNotifier {
  CameraController? _controller;
  List<CameraDescription> _cameras = [];
  bool _isInitialized = false;
  String? _lastError;

  CameraController? get controller => _controller;
  bool get isInitialized => _isInitialized;
  String? get lastError => _lastError;

  Future<void> initialize() async {
    if (_isInitialized) return;
    _cameras = await availableCameras();
    if (_cameras.isEmpty) {
      _lastError = 'No cameras available';
      notifyListeners();
      return;
    }
    final backCamera = _cameras.firstWhere(
      (c) => c.lensDirection == CameraLensDirection.back,
      orElse: () => _cameras.first,
    );
    _controller = CameraController(backCamera, ResolutionPreset.high);
    await _controller!.initialize();
    _isInitialized = true;
    notifyListeners();
  }

  Future<String?> takePicture() async {
    if (!_isInitialized || _controller == null || !_controller!.value.isInitialized) {
      return null;
    }
    try {
      final xFile = await _controller!.takePicture();
      await ImageGallerySaverPlus.saveImage(
        await xFile.readAsBytes(),
        quality: 100,
        name: 'jupai_${DateTime.now().millisecondsSinceEpoch}',
      );
      debugPrint('[CameraService] Photo saved: ${xFile.path}');
      return xFile.path;
    } catch (e) {
      _lastError = 'Failed to take picture: $e';
      debugPrint('[CameraService] $_lastError');
      return null;
    }
  }

  Future<void> disposeCamera() async {
    await _controller?.dispose();
    _controller = null;
    _isInitialized = false;
    notifyListeners();
  }

  @override
  void dispose() {
    disposeCamera();
    super.dispose();
  }
}
