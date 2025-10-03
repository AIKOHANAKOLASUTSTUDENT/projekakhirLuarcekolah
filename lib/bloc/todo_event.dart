abstract class TodoEvent {}

class AddNote extends TodoEvent {
  final String title;
  final String content;
  AddNote(this.title, this.content);
}

class DeleteNote extends TodoEvent {
  final int index;
  DeleteNote(this.index);
}
