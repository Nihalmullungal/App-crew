import 'package:app_crew/domain/note_model/note_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService {
  static final FirebaseFirestore db = FirebaseFirestore.instance;
  static final String note = "Notes",
      title = "Title",
      content = "Content",
      createdAt = "Created_At",
      updatedAt = "Updated_At",
      userId = "User_id";
  static createNote(NoteModel model) async {
    try {
      await db.collection(note).add({
        title: model.title,
        content: model.content,
        createdAt: model.createdAt,
        updatedAt: model.updatedAt,
        userId: model.userId,
      });
    } catch (e) {
      return e.toString();
    }
  }

  static updateNote(NoteModel model) async {
    try {
      await db.collection(note).doc(model.id).update({
        title: model.title,
        content: model.content,
        updatedAt: model.updatedAt,
      });
    } catch (e) {
      return e.toString();
    }
  }

  static deleteNote(String id) async {
    try {
      await db.collection(note).doc(id).delete();
      return true;
    } catch (e) {
      return e.toString();
    }
  }
}
