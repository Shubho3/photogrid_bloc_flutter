import 'package:injectable/injectable.dart';

import '../../domain/repositories/session_repository.dart';
import '../datasources/session_local_data_source.dart';

@LazySingleton(as: SessionRepository)
class SessionRepositoryImpl implements SessionRepository {
  SessionRepositoryImpl(this._local);
  final SessionLocalDataSource _local;

  @override
  Stream<bool> watchIsLoggedIn() => _local.watchIsLoggedIn();

  @override
  Future<bool> getIsLoggedIn() => _local.getIsLoggedIn();

  @override
  Future<void> setLoggedIn(bool value) => _local.setIsLoggedIn(value);
}
