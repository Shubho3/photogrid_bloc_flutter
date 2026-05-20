import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../../session/domain/repositories/session_repository.dart';
import '../../domain/entities/auth_credentials.dart';
import '../../domain/repositories/auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._session);
  final SessionRepository _session;

  static const String _validUsername = 'test';
  static const String _validPassword = '123456';

  @override
  Future<Result<Unit, Failure>> login(AuthCredentials creds) async {
    if (creds.username == _validUsername && creds.password == _validPassword) {
      await _session.setLoggedIn(true);
      return const Ok(Unit.unit);
    }
    return const Err(UnauthorizedFailure('Invalid username or password'));
  }

  @override
  Future<void> logout() => _session.setLoggedIn(false);
}
