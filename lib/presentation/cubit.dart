import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:offline_first/data/Repository/NotesRepository.dart';
import 'package:offline_first/data/model/NoteModel.dart';

class NotesCubit extends Cubit<List<NoteModel>> {
  final repo = NotesRepository();

  NotesCubit() : super([]);

  Future<void> load() async {
    emit(await repo.getNotes());
  }

  Future<void> add(String title, String content) async {
    await repo.add(title, content);
    load();
  }

  Future<void> delete(String id) async {
    await repo.delete(id);
    load();
  }
}
