class UserNote {
  final String id;
  final String lessonId;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserNote({
    required this.id,
    required this.lessonId,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
  });

  UserNote copyWith({String? content}) {
    return UserNote(
      id: id,
      lessonId: lessonId,
      content: content ?? this.content,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }
}
