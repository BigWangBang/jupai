import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'services/permission_service.dart';
import 'services/room_service.dart';
import 'services/nsd_service.dart';
import 'services/udp_multicast_service.dart';
import 'services/camera_service.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider(create: (_) => PermissionService()),
        Provider(create: (_) => NsdService()),
        Provider(create: (_) => UdpMulticastService()),
        ChangeNotifierProvider(create: (_) => RoomService()),
        ChangeNotifierProvider(create: (_) => CameraService()),
      ],
      child: const JupaiApp(),
    ),
  );
}
