import 'participant.dart';

enum RoomRole { host, member }

class Room {
  final String code;
  final String nsdServiceName;
  final RoomRole role;
  final List<Participant> participants;
  final String? hostAddress;

  Room({
    required this.code,
    required this.nsdServiceName,
    required this.role,
    required this.participants,
    this.hostAddress,
  });

  Room copyWith({List<Participant>? participants}) => Room(
    code: code,
    nsdServiceName: nsdServiceName,
    role: role,
    participants: participants ?? this.participants,
    hostAddress: hostAddress,
  );
}
