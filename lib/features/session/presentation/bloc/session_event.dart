import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_event.freezed.dart';

@freezed
sealed class SessionEvent with _$SessionEvent {
  const factory SessionEvent.started() = SessionStarted;
  const factory SessionEvent.changed({required bool isLoggedIn}) =
      SessionChanged;
  const factory SessionEvent.loggedOut() = SessionLoggedOutEvent;
}
