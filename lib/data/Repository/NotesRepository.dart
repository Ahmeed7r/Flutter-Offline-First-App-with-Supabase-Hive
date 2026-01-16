import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:offline_first/data/local/NotesLocalDataSource.dart';
import 'package:offline_first/data/model/NoteModel.dart';
import 'package:offline_first/data/remote/NotesRemoteDataSource.dart';
import 'package:uuid/uuid.dart';

class NotesRepository {
  final local = NotesLocalDataSource();
  final remote = NotesRemoteDataSource();

  Future<List<NoteModel>> getNotes() async {
    final connectivity = await Connectivity().checkConnectivity();
try{
  if (connectivity != ConnectivityResult.none) {
    final remoteNotes = await remote.fetch();
    for (final n in remoteNotes) {
      await local.save(n);
    }
  }
  return local.getAll();
}on SocketException catch(e){
  return local.getAll();
}


  }

  Future<void> add(String title, String content) async {
    final note = NoteModel(
      const Uuid().v4(),
      title,
      content,
      DateTime.now(),
      false,
      true,
    );

    await local.save(note);
    await sync();
  }

  Future<void> delete(String id) async {
    final note = local.box.get(id)!;
    note.deleted = true;
    note.pendingSync = true;
    await note.save();
    await sync();
  }

  Future<void> sync() async {
    /*final connectivity = await Connectivity().checkConnectivity();
    if (connectivity == ConnectivityResult.none) return;*/
 try{
   for (final note in local.pending()) {
     await remote.upsert(note);
     note.pendingSync = false;
     await note.save();
   }
 }catch(ex){
   print("errrrrrrr"+ex.toString());
    }

  }
}
