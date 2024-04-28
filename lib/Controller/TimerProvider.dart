import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';

class TimerProvider with ChangeNotifier {
  int _minutes = 2;
  int _seconds = 60;
  Timer? _timer;

  int get minutes => _minutes;
  int get seconds => _seconds;

  setPrefsStartValue(bool value) async {
    await StreamingSharedPreferences.instance.then((prefs) {
      prefs.setBool('start', value);
      int m = prefs.getInt('minutes', defaultValue: 1000).getValue();
      int s = prefs.getInt('seconds', defaultValue: 1000).getValue();
      if(m != 1000) {
        _minutes = m;
      }
      if(s != 1000) {
        _seconds = s;
      }
    });
  }

  setPrefsTimerValue(int m, int s) async {
    await StreamingSharedPreferences.instance.then((prefs) {
      prefs.setInt('minutes', m);
      prefs.setInt('seconds', s);
    });
  }

  void startTimer() {
    resetTimer();
    if (_timer != null) {
      _timer!.cancel();
    }
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_minutes == 2) {
        _minutes--;
        setPrefsTimerValue(_minutes, _seconds);
      }
      if (_seconds > 0) {
        _seconds--;
        if (_seconds % 60 == 0) {
          if (_minutes != 0) {
            _minutes--;
          }
        }
        setPrefsTimerValue(_minutes, _seconds);
      }
      else {
        _timer!.cancel();
        setPrefsStartValue(false);
        setPrefsTimerValue(1000, 1000);
      }
      notifyListeners();
    });
  }

  void resetTimer() {
    _minutes = 2;
    _seconds = _minutes * 60;
    setPrefsStartValue(true);
    notifyListeners();
  }

  void cancelTimer() {
    if (_timer != null) {
      _timer!.cancel();
    }
    setPrefsStartValue(false);
    setPrefsTimerValue(1000, 1000);
  }

  bool ifTimerComplete() {
    if (_minutes == 0 && _seconds == 0) {
      setPrefsStartValue(false);
      setPrefsTimerValue(1000, 1000);
      return true;
    }
    return false;
  }
}