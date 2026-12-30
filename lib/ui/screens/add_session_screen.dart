import 'package:material_ui/material_ui.dart';
import 'package:piano_tracker/models/practice_session.dart';
import 'package:uuid/uuid.dart';

class AddSessionScreen extends StatefulWidget {
  final PracticeSession? session;
  const AddSessionScreen({super.key, this.session});

  @override
  State<AddSessionScreen> createState() => _AddSessionScreenState();
}

class _AddSessionScreenState extends State<AddSessionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _durationController = TextEditingController();
  final _categoryController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final session = widget.session;
    if (session == null) return; // if adding leave the fields empty

    _durationController.text = (session.durationSeconds ~/ 60).toString();
    _categoryController.text = session.category ?? '';
    _notesController.text = session.notes ?? '';
  }

  @override
  void dispose() {
    _durationController.dispose();
    _categoryController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  /// True when editing and the duration field still shows the prefilled value.
  /// The field holds whole minutes, so the original seconds must be kept.
  bool _isDurationUnchanged(int minutes) {
    final original = widget.session;
    return original != null && minutes == original.durationSeconds ~/ 60;
  }

  void _saveSession() {
    if (!_formKey.currentState!.validate()) return;

    var uuid = const Uuid();

    final minutes = int.parse(_durationController.text.trim());
    final category = _categoryController.text.trim();
    final notes = _notesController.text.trim();
    final session = PracticeSession(
      startTime: widget.session?.startTime ?? DateTime.now(),
      durationSeconds: _isDurationUnchanged(minutes)
          ? widget.session!.durationSeconds
          : minutes * 60,
      category: category.isEmpty ? null : category,
      notes: notes.isEmpty ? null : notes,
      id:
          widget.session?.id ??
          uuid.v4(), // generate a unique ID for the session
    );

    Navigator.pop(context, session);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.session == null ? 'Add session' : 'Edit session'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _durationController,
              decoration: const InputDecoration(
                labelText: 'Duration (minutes)',
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                final minutes = int.tryParse(value?.trim() ?? '');
                // A session under a minute prefills as 0, which is valid
                // as long as the user leaves it alone.
                if (minutes == null ||
                    (minutes <= 0 && !_isDurationUnchanged(minutes))) {
                  return 'Enter a positive number of minutes';
                }
                return null;
              },
            ),
            TextFormField(
              controller: _categoryController,
              decoration: const InputDecoration(labelText: 'Category'),
            ),
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(labelText: 'Notes'),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: _saveSession, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
