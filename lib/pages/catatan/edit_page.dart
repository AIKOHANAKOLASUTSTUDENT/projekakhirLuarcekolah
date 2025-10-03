import 'package:flutter/material.dart';
import '../../models/note.dart';
import '../../komponen/button.dart';
import '../../Komponen/custom_input_field.dart';

class EditPage extends StatefulWidget {
  const EditPage({super.key});

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Catatan")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomInputField(
              controller: titleController,
              hint: "Judul Catatan",
            ),
            const SizedBox(height: 12),
            CustomInputField(
              controller: contentController,
              hint: "Isi Catatan",
            ),
            const SizedBox(height: 20),
            CustomButton(
              label: "Simpan",
              onPressed: () {
                final note = Note(
                  title: titleController.text,
                  content: contentController.text,
                );
                Navigator.pop(context, note);
              },
            ),
          ],
        ),
      ),
    );
  }
}
