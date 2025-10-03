import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/todo_bloc.dart';
import '../../bloc/todo_event.dart';
import '../../bloc/todo_state.dart';
import '../../bloc/theme_cubit.dart';
import '../../models/note.dart'; // Tambahkan baris ini

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue, // AppBar biru
        title: Row(
          children: [
            IconButton(
              icon: const Icon(
                Icons.brightness_6,
                color: Color.fromARGB(255, 239, 240, 242),
              ),
              onPressed: () => context.read<ThemeCubit>().toggleTheme(),
            ),
            const SizedBox(width: 8),
            const Text('Catatan'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              // Arahkan ke halaman login (pastikan route '/login' sudah ada di MaterialApp)
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) {
          return ListView.builder(
            itemCount: state.notes.length,
            itemBuilder: (context, index) {
              final note = state.notes[index];
              return Card(
                color: Colors.grey[200],
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(note['title'] ?? ''),
                  subtitle: Text(
                    note['content'] ?? '',
                    maxLines: 2, // tampilkan maksimal 2 baris
                    overflow: TextOverflow.ellipsis, // sisanya jadi titik-titik
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      context.read<TodoBloc>().add(DeleteNote(index));
                    },
                  ),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/content',
                      arguments: {
                        'title': note['title'],
                        'content': note['content'],
                      },
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final note = await Navigator.pushNamed(context, '/edit');
          if (note != null && note is Note && note.title.isNotEmpty) {
            context.read<TodoBloc>().add(AddNote(note.title, note.content));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
