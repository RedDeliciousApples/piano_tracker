/// Formats a non-negative [totalSeconds] duration for display.
///
/// Uses colon style: "M:SS" under an hour, "H:MM:SS" at an hour or more.
///   0    -> "0:00"
///   45   -> "0:45"
///   3600 -> "1:00:00"
///   3661 -> "1:01:01"
String formatDuration(int totalSeconds) {
  if (totalSeconds < 0) {
    throw ArgumentError.value(
      totalSeconds,
      'totalSeconds',
      'must be non-negative',
    );
  }

  final hours = totalSeconds ~/ 3600;
  final minutes = (totalSeconds % 3600) ~/ 60;
  final seconds = totalSeconds % 60;

  String pad(int n) => n.toString().padLeft(2, '0');

  if (hours > 0) {
    return '$hours:${pad(minutes)}:${pad(seconds)}';
  } else {
    return '$minutes:${pad(seconds)}';
  }
}
