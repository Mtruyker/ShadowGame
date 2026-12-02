class DailyChallenge {
  const DailyChallenge({
    required this.dateKey,
    required this.levelIndex,
    required this.seed,
  });

  final String dateKey;
  final int levelIndex;
  final int seed;

  String get label => '$dateKey · #${seed % 3 + 1}';
}

String dateKey(DateTime date) {
  String two(int value) => value.toString().padLeft(2, '0');
  return '${date.year}-${two(date.month)}-${two(date.day)}';
}

DailyChallenge challengeFor(DateTime date, int levelCount) {
  final key = dateKey(date);
  var hash = 2166136261;
  for (final code in key.codeUnits) {
    hash = ((hash ^ code) * 16777619) & 0x7fffffff;
  }
  return DailyChallenge(
    dateKey: key,
    levelIndex: hash % levelCount,
    seed: hash,
  );
}
