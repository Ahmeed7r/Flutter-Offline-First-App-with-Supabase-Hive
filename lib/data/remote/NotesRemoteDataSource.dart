import 'package:offline_first/data/model/NoteModel.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


class NotesRemoteDataSource {
  final SupabaseClient client = Supabase.instance.client;

  Future<void> upsert(NoteModel note) async {
    await client.from('notes').upsert({
      'id': note.id,
      'title': note.title,
      'content': note.content,
      'updated_at': note.updatedAt.toIso8601String(),
      'is_deleted': note.deleted,
    });
  }

  Future<List<NoteModel>> fetch() async {
    final res = await client.from('notes').select();
    return res.map<NoteModel>((e) => NoteModel(
      e['id'],
      e['title'],
      e['content'],
      DateTime.parse(e['updated_at']),
      e['is_deleted'],
      false,
    )).toList();
  }
}
