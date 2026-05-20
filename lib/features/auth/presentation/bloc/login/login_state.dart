import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_state.freezed.dart';

enum LoginStatus { idle, loading, success, failure }

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    @Default(LoginStatus.idle) LoginStatus status,
    @Default('') String username,
    @Default('') String password,
    String? errorMessage,
  }) = _LoginState;

  const LoginState._();

  bool get isSubmitting => status == LoginStatus.loading;
  bool get canSubmit =>
      status != LoginStatus.loading &&
      username.isNotEmpty &&
      password.isNotEmpty;
}
