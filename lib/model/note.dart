class Note {
  final String id;
  final String title;
  final String content;
  final String category;
  final DateTime createdAt;

  Note({
    required this.id,
    required this.title,
    required this.content,
    this.category = 'General',
    required this.createdAt,
  });

  Note copyWith({
    String? title,
    String? content,
    String? category,
  }) {
    return Note(
      id: id,
      title: title ?? this.title,
      content: content ?? this.content,
      category: category ?? this.category,
      createdAt: createdAt,
    );
  }
}
