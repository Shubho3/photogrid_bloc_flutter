import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_state.freezed.dart';

@freezed
sealed class LoginState with _$LoginState {
  const factory LoginState.editing({
    @Default('') String username,
    @Default('') String password,
  }) = LoginEditing;

  const factory LoginState.submitting({
    required String username,
    required String password,
  }) = LoginSubmitting;

  const factory LoginState.success() = LoginSuccess;

  const factory LoginState.failure({
    required String message,
    required String username,
    required String password,
  }) = LoginFailure;

  const LoginState._();

  bool get canSubmit => switch (this) {
    LoginEditing(:final username, :final password) =>
      username.isNotEmpty && password.isNotEmpty,
    _ => false,
  };
}
