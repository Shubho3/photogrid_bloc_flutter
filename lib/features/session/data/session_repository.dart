import 'package:injectable/injectable.dart';

import 'session_local_data_source.dart';

@lazySingleton
class SessionRepository {
  SessionRepository(this._local);
  final SessionLocalDataSource _local;

  Stream<bool> watchIsLoggedIn() => _local.watchIsLoggedIn();
  Future<bool> getIsLoggedIn() => _local.getIsLoggedIn();
  Future<void> setLoggedIn(bool value) => _local.setIsLoggedIn(value);
}
