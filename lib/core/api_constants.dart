class ApiConstants {
  ApiConstants._();

  static const String pexelsBaseUrl = 'https://api.pexels.com/';
  static const String pexelsApiKey = String.fromEnvironment(
    'PEXELS_API_KEY',
    defaultValue: 'YOUR_PEXELS_API_KEY',
  );

  static const int pagingInitialPage = 1;
  static const int pagingPageSize = 20;
  static const int pagingPrefetchDistance = 4;

  static const String curatedEndpoint = 'v1/curated';
  static const String photoByIdEndpoint = 'v1/photos';

  static const Duration networkTimeout = Duration(seconds: 30);
}
