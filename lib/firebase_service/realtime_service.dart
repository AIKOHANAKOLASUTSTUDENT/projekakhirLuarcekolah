import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class RealtimeService {
  final DatabaseReference dbRef = FirebaseDatabase.instance.ref("notes");
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Tambah catatan baru
  Future<void> addNote(String title, String content) async {
    final user = _auth.currentUser!;
    final newNote = dbRef.push();
    await newNote.set({'title': title, 'Content': content, 'userId': user.uid});
  }

  /// Ambil catatan realtime sesuai user
  Stream<DatabaseEvent> getNotes() {
    final user = _auth.currentUser!;
    return dbRef.orderByChild('userId').equalTo(user.uid).onValue;
  }

  /// Hapus catatan
  Future<void> deleteNote(String noteId) async {
    await dbRef.child(noteId).remove();
  }
}
