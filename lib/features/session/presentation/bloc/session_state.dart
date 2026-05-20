import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_state.freezed.dart';

@freezed
sealed class SessionState with _$SessionState {
  const factory SessionState.unknown() = SessionUnknown;
  const factory SessionState.authenticated() = SessionAuthenticated;
  const factory SessionState.unauthenticated() = SessionUnauthenticated;
}
