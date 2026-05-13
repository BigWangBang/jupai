class Participant {
  final String id;
  final String name;
  final String avatarInitial;
  final int avatarColorIndex;
  final bool isOnline;

  Participant({
    required this.id,
    required this.name,
    required this.avatarInitial,
    required this.avatarColorIndex,
    this.isOnline = false,
  });

  Participant copyWith({bool? isOnline}) => Participant(
    id: id,
    name: name,
    avatarInitial: avatarInitial,
    avatarColorIndex: avatarColorIndex,
    isOnline: isOnline ?? this.isOnline,
  );
}
