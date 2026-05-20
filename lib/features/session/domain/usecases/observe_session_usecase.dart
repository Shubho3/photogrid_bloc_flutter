import 'package:injectable/injectable.dart';

import '../repositories/session_repository.dart';

@injectable
class ObserveSessionUseCase {
  ObserveSessionUseCase(this._repository);
  final SessionRepository _repository;

  Stream<bool> call() => _repository.watchIsLoggedIn();
}
