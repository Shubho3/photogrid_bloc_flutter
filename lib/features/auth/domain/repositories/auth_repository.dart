import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../entities/auth_credentials.dart';

abstract class AuthRepository {
  Future<Result<Unit, Failure>> login(AuthCredentials credentials);
  Future<void> logout();
}
