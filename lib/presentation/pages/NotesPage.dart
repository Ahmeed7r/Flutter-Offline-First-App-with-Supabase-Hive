import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:offline_first/presentation/cubit.dart';


class NotesPage extends StatelessWidget {
  const NotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<NotesCubit>().load();

    final title = TextEditingController();
    final content = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('My Notes')),
      body: BlocBuilder<NotesCubit, List>(
        builder: (_, notes) {
          return ListView(
            children: notes
                .where((n) => !n.deleted)
                .map<Widget>((n) => Container(
   margin: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.blueGrey,
                    borderRadius: BorderRadius.circular(15)
                  ),
                  child: ListTile(
                                title: Text(n.title,style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 22),),
                                subtitle: Text(n.content,style: TextStyle(color: Colors.white,fontWeight: FontWeight.normal,fontSize: 18)),
                                trailing: IconButton(
                  icon: const Icon(Icons.delete,color: Colors.red,),
                  onPressed: () =>
                      context.read<NotesCubit>().delete(n.id),
                                ),
                              ),
                ),
              
            )
                .toList(),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await showDialog(
            context: context,
            builder: (_) => AlertDialog(
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: title, decoration: const InputDecoration(labelText: 'Title')),
                  TextField(controller: content, decoration: const InputDecoration(labelText: 'Content')),
                  ElevatedButton(
                    onPressed: () {
                      context.read<NotesCubit>().add(title.text, content.text);
                      title.clear();
                      content.clear();
                      Navigator.pop(context);
                    },
                    child: const Text('Save'),
                  )
                ],
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
