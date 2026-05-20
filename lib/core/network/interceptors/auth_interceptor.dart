import 'package:dio/dio.dart';

import '../../constants/api_constants.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['Authorization'] = ApiConstants.pexelsApiKey;
    handler.next(options);
  }
}
