import 'package:material_ui/material_ui.dart';
import 'package:piano_tracker/models/practice_session.dart';
import 'package:piano_tracker/services/duration_format.dart';

class PracticeListView extends StatelessWidget {
  final List<PracticeSession> sessions;

  const PracticeListView({super.key, required this.sessions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Practice Sessions')),
      body: ListView.builder(
        itemCount: sessions.length,
        itemBuilder: (context, index) {
          final session = sessions[index];
          return ListTile(
            title: Text(session.category ?? 'Practice session'),
            subtitle: Text(
              '${formatDuration(session.durationSeconds)}'
              '${session.notes == null ? '' : ' - ${session.notes}'}',
            ),
          );
        },
      ),
    );
  }
}
