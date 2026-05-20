import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../core/utils/subscriptions_mixin.dart';
import '../data/session_repository.dart';
import 'session_state.dart';

@lazySingleton
class SessionCubit extends Cubit<SessionState> with SubscriptionsMixin {
  SessionCubit(this._repo) : super(const SessionState.unknown()) {
    addSubscription(
      _repo.watchIsLoggedIn().listen((isLoggedIn) {
        emit(
          isLoggedIn
              ? const SessionState.authenticated()
              : const SessionState.unauthenticated(),
        );
      }),
    );
  }

  final SessionRepository _repo;

  Future<void> logout() => _repo.setLoggedIn(false);
}
