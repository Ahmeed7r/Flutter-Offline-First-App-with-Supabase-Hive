import 'package:hive/hive.dart';



class NoteModel extends HiveObject {

  String id;


  String title;


  String content;


  DateTime updatedAt;


  bool deleted;


  bool pendingSync;

  NoteModel(
      this.id,
      this.title,
      this.content,
      this.updatedAt,
      this.deleted,
      this.pendingSync,
      );
}
