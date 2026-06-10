import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LevelRecord {
  const LevelRecord({required this.bestTime, required this.bestTaps});

  final double bestTime;
  final int bestTaps;

  Map<String, Object> toJson() => {'time': bestTime, 'taps': bestTaps};

  factory LevelRecord.fromJson(Map<String, dynamic> json) => LevelRecord(
    bestTime: (json['time'] as num).toDouble(),
    bestTaps: json['taps'] as int,
  );
}

class ProgressService extends ChangeNotifier {
  ProgressService._(this._prefs, this._records);

  static const _recordsKey = 'progress.records.v1';
  final SharedPreferences _prefs;
  final Map<int, LevelRecord> _records;

  static Future<ProgressService> load() async {
    final prefs = await SharedPreferences.getInstance();
    return ProgressService._(
      prefs,
      decodeRecords(prefs.getString(_recordsKey)),
    );
  }

  static Map<int, LevelRecord> decodeRecords(String? value) {
    if (value == null || value.isEmpty) return {};
    try {
      final decoded = jsonDecode(value) as Map<String, dynamic>;
      return decoded.map(
        (key, record) => MapEntry(
          int.parse(key),
          LevelRecord.fromJson(record as Map<String, dynamic>),
        ),
      );
    } on Object {
      return {};
    }
  }

  static String encodeRecords(Map<int, LevelRecord> records) => jsonEncode(
    records.map((key, value) => MapEntry(key.toString(), value.toJson())),
  );

  Set<int> get completedLevels => _records.keys.toSet();
  int get nextPlayableLevel => (_records.length + 1).clamp(1, 15);
  bool isCompleted(int levelId) => _records.containsKey(levelId);
  bool isUnlocked(int levelId) =>
      levelId == 1 || _records.containsKey(levelId - 1);
  LevelRecord? recordFor(int levelId) => _records[levelId];

  Future<void> completeLevel(int levelId, double time, int taps) async {
    final current = _records[levelId];
    _records[levelId] = LevelRecord(
      bestTime: current == null
          ? time
          : (time < current.bestTime ? time : current.bestTime),
      bestTaps: current == null
          ? taps
          : (taps < current.bestTaps ? taps : current.bestTaps),
    );
    notifyListeners();
    await _save();
  }

  Future<void> reset() async {
    _records.clear();
    notifyListeners();
    await _prefs.remove(_recordsKey);
  }

  Future<void> _save() async {
    await _prefs.setString(_recordsKey, encodeRecords(_records));
  }
}
