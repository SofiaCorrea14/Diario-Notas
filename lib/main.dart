import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:diario_notas/database/app_database.dart';
import 'package:diario_notas/firebase_options.dart';
import 'package:diario_notas/screens/home_screen.dart';
import 'package:diario_notas/services/note_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  
  final db = AppDatabase();
  final service = NoteService(db);
  
  runApp(MyApp(service: service));
}

class MyApp extends StatelessWidget {
  final NoteService service;
  const MyApp({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Diario Personal',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: HomeScreen(service: service),
    );
  }
}