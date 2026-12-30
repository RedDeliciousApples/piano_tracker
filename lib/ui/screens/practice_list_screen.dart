import 'package:material_ui/material_ui.dart';
import 'package:piano_tracker/data/session_repository.dart';
import 'package:piano_tracker/models/practice_session.dart';
import 'package:piano_tracker/services/duration_format.dart';
import 'package:piano_tracker/ui/screens/add_session_screen.dart';

class SessionsScreen extends StatefulWidget {
  final SessionRepository repository;

  const SessionsScreen({super.key, required this.repository});

  @override
  State<SessionsScreen> createState() => _SessionsScreenState();
}

class _SessionsScreenState extends State<SessionsScreen> {
  late Future<List<PracticeSession>> _sessions;

  @override
  void initState() {
    super.initState();
    _sessions = widget.repository.getAll();
  }

  Future<void> _deleteSession(PracticeSession session) async {
    try {
      await widget.repository.delete(session.id);
      if (!mounted) return;

      setState(() {
        _sessions = widget.repository.getAll();
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error deleting session: $e')));
    }
  }

  Future<void> _addSession() async {
    try {
      final session = await Navigator.push<PracticeSession>(
        context,
        MaterialPageRoute(builder: (_) => const AddSessionScreen()),
      );
      if (!mounted || session == null) return;

      await widget.repository.insert(session);
      if (!mounted) return;

      setState(() {
        _sessions = widget.repository.getAll();
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error adding session: $e')));
    }
  }

  Future<void> _editSession(PracticeSession currentSession) async {
    try {
      final session = await Navigator.push<PracticeSession>(
        context,
        MaterialPageRoute(
          builder: (_) => AddSessionScreen(session: currentSession),
        ),
      );
      if (!mounted || session == null) return;

      await widget.repository.update(session);
      if (!mounted) return;

      setState(() {
        _sessions = widget.repository.getAll();
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error editing session: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<PracticeSession>>(
      future: _sessions,
      builder: (context, snapshot) {
        // Only on first load; reloads keep showing the previous list.
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          return const Scaffold(
            body: Center(child: Text('Unable to load sessions')),
          );
        }
        return PracticeListView(
          sessions: snapshot.data ?? const [],
          onAddSession: _addSession,
          onEditSession: (session) {
            _editSession(session);
          },
          onDeleteSession: (session) {
            _deleteSession(session);
          },
        );
      },
    );
  }
}

class PracticeListView extends StatelessWidget {
  final List<PracticeSession> sessions;
  final VoidCallback? onAddSession;
  final ValueChanged<PracticeSession>? onEditSession;
  final void Function(PracticeSession)? onDeleteSession;

  const PracticeListView({
    super.key,
    required this.sessions,
    this.onAddSession,
    this.onEditSession,
    this.onDeleteSession,
  });

  Future<void> _confirmDeleteSession(
    BuildContext context,
    PracticeSession session,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete session'),
        content: const Text('Are you sure you want to delete this session?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      onDeleteSession?.call(session);
    }
  }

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
                  onTap: onEditSession == null
                      ? null
                      : () => onEditSession!(session),
                  title: Text(session.category ?? 'Practice session'),
                  subtitle: Text(
                    '${formatDuration(session.durationSeconds)}'
                    '${session.notes == null ? '' : ' - ${session.notes}'}',
                  ),
                  trailing: onDeleteSession == null
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () =>
                              _confirmDeleteSession(context, session),
                          tooltip: 'Delete session',
                        ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: onAddSession,
        tooltip: 'Add practice session',
        child: const Icon(Icons.add),
      ),
    );
  }
}
