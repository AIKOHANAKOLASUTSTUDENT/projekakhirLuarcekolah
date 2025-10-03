import 'package:flutter_bloc/flutter_bloc.dart';
import 'todo_event.dart';
import 'todo_state.dart';
import '../firebase_service/notification_service.dart'; //

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(TodoState(notes: [])) {
    on<AddNote>((event, emit) async {
      final updatedNotes = List<Map<String, String>>.from(state.notes)
        ..add({'title': event.title, 'content': event.content});

      await NotificationService.showLocalNotification(
        "Catatan Baru",
        "Catatan '${event.title}' berhasil ditambahkan!",
      );

      emit(state.copyWith(notes: updatedNotes));
    });

    on<DeleteNote>((event, emit) {
      final updatedNotes = List<Map<String, String>>.from(state.notes);
      if (event.index >= 0 && event.index < updatedNotes.length) {
        updatedNotes.removeAt(event.index);
        emit(state.copyWith(notes: updatedNotes));
      }
    });
  }
}
