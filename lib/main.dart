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
        ChangeNotifierProxyProvider2<NsdService, UdpMulticastService, RoomService>(
          create: (ctx) => RoomService(ctx.read<NsdService>(), ctx.read<UdpMulticastService>()),
          update: (ctx, nsd, udp, previous) => previous ?? RoomService(nsd, udp),
        ),
        ChangeNotifierProvider(create: (_) => CameraService()),
      ],
      child: const JupaiApp(),
    ),
  );
}
