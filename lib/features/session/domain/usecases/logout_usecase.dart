import 'package:injectable/injectable.dart';

import '../repositories/session_repository.dart';

@injectable
class LogoutUseCase {
  LogoutUseCase(this._repository);
  final SessionRepository _repository;

  Future<void> call() => _repository.setLoggedIn(false);
}
