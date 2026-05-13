import 'package:flutter_test/flutter_test.dart';
import 'package:jupai_app/services/room_service.dart';

void main() {
  test('generates 6-digit room code', () {
    final code = RoomService.generateRoomCode();
    expect(code.length, 6);
    expect(int.tryParse(code), isNotNull);
  });
}