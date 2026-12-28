import 'package:material_ui/material_ui.dart';
import 'package:piano_tracker/ui/screens/practice_list_screen.dart';
import 'package:piano_tracker/data/database.dart';
import 'package:piano_tracker/data/session_repository.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final db = await AppDatabase.instance.database; 
  final repository = SessionRepository(db);

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.repository});
  final SessionRepository repository;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Piano Tracker',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: SessionsScreen(repository: repository),
    );
  }
}
