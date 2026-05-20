import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class SessionLocalDataSource {
  Stream<bool> watchIsLoggedIn();
  Future<bool> getIsLoggedIn();
  Future<void> setIsLoggedIn(bool value);
  void dispose();
}

@LazySingleton(as: SessionLocalDataSource)
class SessionLocalDataSourceImpl implements SessionLocalDataSource {
  SessionLocalDataSourceImpl(this._prefs) {
    _subject.add(_prefs.getBool(_key) ?? false);
  }

  static const String _key = 'is_logged_in';
  final SharedPreferences _prefs;
  final BehaviorSubject<bool> _subject = BehaviorSubject<bool>();

  @override
  Stream<bool> watchIsLoggedIn() => _subject.stream;

  @override
  Future<bool> getIsLoggedIn() async => _prefs.getBool(_key) ?? false;

  @override
  Future<void> setIsLoggedIn(bool value) async {
    await _prefs.setBool(_key, value);
    _subject.add(value);
  }

  @override
  @disposeMethod
  void dispose() => _subject.close();
}
