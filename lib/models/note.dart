class Note {
  final String title;
  final String content;

  Note({required this.title, required this.content});

  Map<String, String> toMap() {
    return {
      'title': title,
      'content': content,
    };
  }

  factory Note.fromMap(Map<String, String> map) {
    return Note(
      title: map['title'] ?? '',
      content: map['content'] ?? '',
    );
  }
}
