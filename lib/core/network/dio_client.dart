import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../api_constants.dart';
import 'auth_interceptor.dart';
import 'connectivity_interceptor.dart';
import 'logging_interceptor.dart';
import 'network_info.dart';

@module
abstract class DioModule {
  @lazySingleton
  Dio dio(NetworkInfo networkInfo) {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.pexelsBaseUrl,
        connectTimeout: ApiConstants.networkTimeout,
        receiveTimeout: ApiConstants.networkTimeout,
        sendTimeout: ApiConstants.networkTimeout,
        responseType: ResponseType.json,
        contentType: 'application/json',
      ),
    );
    dio.interceptors.addAll([
      ConnectivityInterceptor(networkInfo),
      AuthInterceptor(),
      LoggingInterceptor(),
    ]);
    return dio;
  }
}
