import 'package:material_ui/material_ui.dart';
import 'package:piano_tracker/data/session_repository.dart';
import 'package:piano_tracker/models/practice_session.dart';
import 'package:piano_tracker/services/duration_format.dart';

class SessionsScreen extends StatefulWidget {
  final SessionRepository repository;

  const SessionsScreen({super.key, required this.repository});

  @override
  State<SessionsScreen> createState() => _SessionsScreenState();
}

class _SessionsScreenState extends State<SessionsScreen> {
  late final Future<List<PracticeSession>> _sessions;

  @override
  void initState() {
    super.initState();
    _sessions = widget.repository.getAll();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<PracticeSession>>(
      future: _sessions,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          return const Scaffold(
            body: Center(child: Text('Unable to load sessions')),
          );
        }
        return PracticeListView(sessions: snapshot.data ?? const []);
      },
    );
  }
}

class PracticeListView extends StatelessWidget {
  final List<PracticeSession> sessions;

  const PracticeListView({super.key, required this.sessions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Practice Sessions')),
      body: sessions.isEmpty
          ? const Center(
              child: Text('No practice sessions yet. Add one to get started!'),
            )
          : ListView.builder(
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
