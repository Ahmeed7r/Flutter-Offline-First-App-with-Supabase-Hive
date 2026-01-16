import 'package:hive/hive.dart';
import 'package:offline_first/data/model/NoteModel.dart';


class NotesLocalDataSource {
  final Box<NoteModel> box = Hive.box('notes');

  List<NoteModel> getAll() => box.values.toList();

  Future<void> save(NoteModel note) async {
    await box.put(note.id, note);
  }

  List<NoteModel> pending() =>
      box.values.where((e) => e.pendingSync).toList();
}
