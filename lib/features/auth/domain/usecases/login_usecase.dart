import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../entities/auth_credentials.dart';
import '../repositories/auth_repository.dart';

@injectable
class LoginUseCase {
  LoginUseCase(this._repository);
  final AuthRepository _repository;

  Future<Result<Unit, Failure>> call(AuthCredentials credentials) =>
      _repository.login(credentials);
}
