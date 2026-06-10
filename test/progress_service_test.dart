import 'package:flutter_test/flutter_test.dart';
import 'package:glyph_gravity/services/progress_service.dart';

void main() {
  test('progress records survive JSON serialization', () {
    const records = {
      1: LevelRecord(bestTime: 12.4, bestTaps: 5),
      2: LevelRecord(bestTime: 20, bestTaps: 8),
    };

    final decoded = ProgressService.decodeRecords(
      ProgressService.encodeRecords(records),
    );

    expect(decoded.keys, containsAll([1, 2]));
    expect(decoded[1]!.bestTime, 12.4);
    expect(decoded[2]!.bestTaps, 8);
  });

  test('corrupt progress data falls back to an empty map', () {
    expect(ProgressService.decodeRecords('{not-json'), isEmpty);
  });
}
