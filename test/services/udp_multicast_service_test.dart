import 'package:flutter_test/flutter_test.dart';
import 'package:jupai_app/services/udp_multicast_service.dart';

void main() {
  test('SHUTTER command format is correct', () {
    final cmd = ShutterCommand.encode('824716', 1715600000000);
    expect(cmd, 'SHUTTER|824716|1715600000000');
    final parsed = ShutterCommand.parse(cmd);
    expect(parsed?.roomCode, '824716');
    expect(parsed?.timestamp, 1715600000000);
  });

  test('parse returns null for invalid command', () {
    expect(ShutterCommand.parse('INVALID'), null);
  });
}