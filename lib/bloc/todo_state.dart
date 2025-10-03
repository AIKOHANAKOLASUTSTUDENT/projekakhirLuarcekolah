class TodoState {
  final List<Map<String, String>> notes;
  TodoState({required this.notes});

  TodoState copyWith({List<Map<String, String>>? notes}) {
    return TodoState(notes: notes ?? this.notes);
  }
}
