import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsService extends ChangeNotifier {
  SettingsService._(this._prefs)
    : soundEnabled = _prefs.getBool(_soundKey) ?? false,
      hapticsEnabled = _prefs.getBool(_hapticsKey) ?? true,
      reduceMotion = _prefs.getBool(_reduceMotionKey) ?? false;

  static const _soundKey = 'settings.sound';
  static const _hapticsKey = 'settings.haptics';
  static const _reduceMotionKey = 'settings.reduceMotion';

  final SharedPreferences _prefs;

  bool soundEnabled;
  bool hapticsEnabled;
  bool reduceMotion;

  static Future<SettingsService> load() async {
    return SettingsService._(await SharedPreferences.getInstance());
  }

  Future<void> setSoundEnabled(bool value) async {
    soundEnabled = value;
    notifyListeners();
    await _prefs.setBool(_soundKey, value);
  }

  Future<void> setHapticsEnabled(bool value) async {
    hapticsEnabled = value;
    notifyListeners();
    await _prefs.setBool(_hapticsKey, value);
  }

  Future<void> setReduceMotion(bool value) async {
    reduceMotion = value;
    notifyListeners();
    await _prefs.setBool(_reduceMotionKey, value);
  }
}
