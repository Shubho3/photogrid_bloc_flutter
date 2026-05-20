import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../data/auth_credentials.dart';
import '../data/auth_repository.dart';
import 'login_state.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._auth) : super(const LoginState.editing());

  final AuthRepository _auth;

  void usernameChanged(String value) {
    switch (state) {
      case LoginEditing(:final password):
        emit(LoginState.editing(username: value, password: password));
      case LoginFailure(:final password):
        emit(LoginState.editing(username: value, password: password));
      case _:
        break;
    }
  }

  void passwordChanged(String value) {
    switch (state) {
      case LoginEditing(:final username):
        emit(LoginState.editing(username: username, password: value));
      case LoginFailure(:final username):
        emit(LoginState.editing(username: username, password: value));
      case _:
        break;
    }
  }

  Future<void> submit() async {
    if (state is LoginSubmitting) return;
    final current = state;
    if (current is! LoginEditing) return;
    if (!current.canSubmit) return;

    emit(
      LoginState.submitting(
        username: current.username,
        password: current.password,
      ),
    );

    final result = await _auth.login(
      AuthCredentials(
        username: current.username,
        password: current.password,
      ),
    );

    result.fold(
      (_) => emit(const LoginState.success()),
      (failure) => emit(
        LoginState.failure(
          message: failure.message,
          username: current.username,
          password: current.password,
        ),
      ),
    );
  }
}
