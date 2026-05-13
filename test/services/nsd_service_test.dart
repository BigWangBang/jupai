import 'package:flutter_test/flutter_test.dart';
import 'package:jupai_app/services/nsd_service.dart';

void main() {
  test('generates correct NSD service name from room code', () {
    final serviceName = NsdService.serviceNameForCode('824716');
    expect(serviceName, 'jupai_room_824716');
  });
}
