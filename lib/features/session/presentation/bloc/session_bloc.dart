import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/observe_session_usecase.dart';
import 'session_event.dart';
import 'session_state.dart';

@lazySingleton
class SessionBloc extends Bloc<SessionEvent, SessionState> {
  SessionBloc(this._observeSession, this._logout)
    : super(const SessionState.unknown()) {
    on<SessionStarted>(_onStarted);
    on<SessionChanged>(_onChanged);
    on<SessionLoggedOutEvent>(_onLoggedOut);
    add(const SessionEvent.started());
  }

  final ObserveSessionUseCase _observeSession;
  final LogoutUseCase _logout;
  StreamSubscription<bool>? _subscription;

  Future<void> _onStarted(
    SessionStarted event,
    Emitter<SessionState> emit,
  ) async {
    await _subscription?.cancel();
    _subscription = _observeSession().listen((isLoggedIn) {
      add(SessionEvent.changed(isLoggedIn: isLoggedIn));
    });
  }

  void _onChanged(SessionChanged event, Emitter<SessionState> emit) {
    emit(
      event.isLoggedIn
          ? const SessionState.authenticated()
          : const SessionState.unauthenticated(),
    );
  }

  Future<void> _onLoggedOut(
    SessionLoggedOutEvent event,
    Emitter<SessionState> emit,
  ) async {
    await _logout();
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
