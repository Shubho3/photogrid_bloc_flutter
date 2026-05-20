abstract class SessionRepository {
  Stream<bool> watchIsLoggedIn();
  Future<bool> getIsLoggedIn();
  Future<void> setLoggedIn(bool value);
}
