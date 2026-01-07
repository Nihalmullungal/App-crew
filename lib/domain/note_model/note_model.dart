class NoteModel {
  final String? id;
  final String title;
  final String content;
  final String createdAt;
  final String updatedAt;
  final String userId;

  NoteModel({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    required this.userId,
  });
}
