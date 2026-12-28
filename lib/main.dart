import 'package:material_ui/material_ui.dart';
import 'package:piano_tracker/models/practice_session.dart';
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
      home: FutureBuilder<List<PracticeSession>>(
        future: repository.getAll(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          if (snapshot.hasError) {
            return Scaffold(
              body: Center(child: Text('Unable to load sessions')),
            );
          }
          return PracticeListView(sessions: snapshot.data ?? const []);
        },
      ),
    );
  }
}
