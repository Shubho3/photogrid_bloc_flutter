import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../../core/utils/result.dart';
import '../../session/data/session_repository.dart';
import 'auth_credentials.dart';

@lazySingleton
class AuthRepository {
  AuthRepository(this._session);
  final SessionRepository _session;

  static const String _validUsername = 'test';
  static const String _validPassword = '123456';

  Future<Result<Unit, Failure>> login(AuthCredentials creds) async {
    if (creds.username == _validUsername && creds.password == _validPassword) {
      await _session.setLoggedIn(true);
      return const Ok(Unit.unit);
    }
    return const Err(UnauthorizedFailure('Invalid username or password'));
  }

  Future<void> logout() => _session.setLoggedIn(false);
}
