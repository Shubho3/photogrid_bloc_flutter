sealed class LoginState {
  const LoginState();

  const factory LoginState.editing({
    String username,
    String password,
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

  bool get canSubmit => switch (this) {
        LoginEditing(:final username, :final password) =>
          username.isNotEmpty && password.isNotEmpty,
        _ => false,
      };
}

class LoginEditing extends LoginState {
  final String username;
  final String password;

  const LoginEditing({
    this.username = '',
    this.password = '',
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoginEditing &&
          runtimeType == other.runtimeType &&
          username == other.username &&
          password == other.password;

  @override
  int get hashCode => username.hashCode ^ password.hashCode;
}

class LoginSubmitting extends LoginState {
  final String username;
  final String password;

  const LoginSubmitting({
    required this.username,
    required this.password,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoginSubmitting &&
          runtimeType == other.runtimeType &&
          username == other.username &&
          password == other.password;

  @override
  int get hashCode => username.hashCode ^ password.hashCode;
}

class LoginSuccess extends LoginState {
  const LoginSuccess();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoginSuccess && runtimeType == other.runtimeType;

  @override
  int get hashCode => runtimeType.hashCode;
}

class LoginFailure extends LoginState {
  final String message;
  final String username;
  final String password;

  const LoginFailure({
    required this.message,
    required this.username,
    required this.password,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoginFailure &&
          runtimeType == other.runtimeType &&
          message == other.message &&
          username == other.username &&
          password == other.password;

  @override
  int get hashCode => message.hashCode ^ username.hashCode ^ password.hashCode;
}
