import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:offline_first/data/model/NoteAdapter.dart';
import 'package:offline_first/data/model/NoteModel.dart';
import 'package:offline_first/presentation/auth/authCubit.dart';
import 'package:offline_first/presentation/auth/loginPage.dart';
import 'package:offline_first/presentation/cubit.dart';
import 'package:offline_first/presentation/pages/NotesPage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


Future<void> main() async {
  await dotenv.load(fileName: ".env");
  final supabase_Url = dotenv.env['SUPABASE_URL']!;
  final supabase_AnonKey = dotenv.env['SUPABASE_ANON_KEY']!;
  WidgetsFlutterBinding.ensureInitialized();


  await Supabase.initialize(
    url: supabase_Url,
    anonKey:supabase_AnonKey ,
  );

  await Hive.initFlutter();
  Hive.registerAdapter(NoteAdapter());
  await Hive.openBox<NoteModel>('notes');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit()),
        BlocProvider(create: (_) => NotesCubit()),
      ],
      child: MaterialApp(
        home: Supabase.instance.client.auth.currentUser == null
            ? const LoginPage()
            : const NotesPage(),
      ),
    );
  }
}
