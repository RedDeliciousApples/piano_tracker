import 'package:material_ui/material_ui.dart';
import 'package:piano_tracker/models/practice_session.dart';

class PracticeListView extends StatelessWidget {
  static final List<PracticeSession> _mockSessions = [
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

  final List<PracticeSession> sessions;

  const PracticeListView({super.key, required this.sessions});

  @override
  Widget build(BuildContext context) {
    final displayedSessions = sessions.isEmpty ? _mockSessions : sessions;

    return Scaffold(
      appBar: AppBar(title: const Text('Practice Sessions')),
      body: ListView.builder(
        itemCount: displayedSessions.length,
        itemBuilder: (context, index) {
          final session = displayedSessions[index];
          return ListTile(
            title: Text(session.category ?? 'Practice session'),
            subtitle: Text(
              '${session.durationSeconds ~/ 60} minutes'
              '${session.notes == null ? '' : ' - ${session.notes}'}',
            ),
          );
        },
      ),
    );
  }
}