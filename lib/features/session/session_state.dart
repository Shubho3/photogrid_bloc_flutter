sealed class SessionState {
  const SessionState();

  const factory SessionState.unknown() = SessionUnknown;
  const factory SessionState.authenticated() = SessionAuthenticated;
  const factory SessionState.unauthenticated() = SessionUnauthenticated;
}

class SessionUnknown extends SessionState {
  const SessionUnknown();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SessionUnknown && runtimeType == other.runtimeType;

  @override
  int get hashCode => runtimeType.hashCode;
}

class SessionAuthenticated extends SessionState {
  const SessionAuthenticated();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SessionAuthenticated && runtimeType == other.runtimeType;

  @override
  int get hashCode => runtimeType.hashCode;
}

class SessionUnauthenticated extends SessionState {
  const SessionUnauthenticated();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SessionUnauthenticated && runtimeType == other.runtimeType;

  @override
  int get hashCode => runtimeType.hashCode;
}
