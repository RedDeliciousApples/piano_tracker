class PracticeSession {
  final String id;
  final int durationSeconds;
  final DateTime startTime;
  final String? category;
  final String? notes;

  PracticeSession({
    required this.id,
    required this.durationSeconds,
    required this.startTime,
    this.category,
    this.notes,
  });


//override equality operator and hashCode
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is PracticeSession &&
        other.id == id &&
        other.durationSeconds == durationSeconds &&
        other.startTime == startTime &&
        other.category == category &&
        other.notes == notes;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      durationSeconds,
      startTime,
      category,
      notes,
    );
  }
}