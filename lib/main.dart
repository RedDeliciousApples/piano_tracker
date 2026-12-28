import 'package:material_ui/material_ui.dart';
import 'package:piano_tracker/models/practice_session.dart';
import 'package:piano_tracker/ui/screens/practice_list_screen.dart';

final List<PracticeSession> _mockSessions = [
  PracticeSession(
    id: 'mock-1',
    durationSeconds: 1800,
    startTime: DateTime(2026, 12, 25, 17, 30),
    category: 'Scales',
    notes: 'Major scales',
  ),
  PracticeSession(
    id: 'mock-2',
    durationSeconds: 2400,
    startTime: DateTime(2026, 12, 26, 10),
    category: 'Repertoire',
    notes: 'Moonlight Sonata',
  ),
  PracticeSession(
    id: 'mock-3',
    durationSeconds: 1200,
    startTime: DateTime(2026, 12, 27, 15),
    category: 'Technique',
    notes: 'Arpeggios',
  ),
];

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Piano Tracker',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: PracticeListView(sessions: _mockSessions),
    );
  }
}
