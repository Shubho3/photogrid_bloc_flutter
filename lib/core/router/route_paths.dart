class RoutePaths {
  RoutePaths._();

  static const String splash = '/splash';
  static const String login = '/login';
  static const String photos = '/photos';
  static const String photoDetail = ':id';

  static String photoDetailFor(int id) => '/photos/$id';
}
