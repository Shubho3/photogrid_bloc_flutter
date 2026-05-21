import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'api_constants.dart';
import 'network/auth_interceptor.dart';
import 'network/connectivity_interceptor.dart';
import 'network/logging_interceptor.dart';
import 'network/network_info.dart';
import 'storage/app_database.dart';

import '../features/auth/auth_repository.dart';
import '../features/auth/login_cubit.dart';
import '../features/photo_detail/photo_detail_cubit.dart';
import '../features/photos/photo_repository.dart';
import '../features/photos/photos_bloc.dart';
import '../features/photos/photos_local_data_source.dart';
import '../features/photos/photos_remote_data_source.dart';
import '../features/session/session_cubit.dart';
import '../features/session/session_local_data_source.dart';
import '../features/session/session_repository.dart';

final GetIt getIt = GetIt.instance;

Future<GetIt> configureDependencies() async {
  // Pre-resolve
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  // Core external / modules
  getIt.registerLazySingleton<Connectivity>(() => Connectivity());
  getIt.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(getIt<Connectivity>()),
  );

  // Dio Client
  getIt.registerLazySingleton<Dio>(() {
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
      ConnectivityInterceptor(getIt<NetworkInfo>()),
      AuthInterceptor(),
      LoggingInterceptor(),
    ]);
    return dio;
  });

  // AppDatabase
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());

  // Features - Session
  getIt.registerLazySingleton<SessionLocalDataSource>(
    () => SessionLocalDataSourceImpl(getIt<SharedPreferences>()),
    dispose: (instance) => instance.dispose(),
  );
  getIt.registerLazySingleton<SessionRepository>(
    () => SessionRepository(getIt<SessionLocalDataSource>()),
  );
  getIt.registerLazySingleton<SessionCubit>(
    () => SessionCubit(getIt<SessionRepository>()),
  );

  // Features - Photos
  getIt.registerLazySingleton<PhotosLocalDataSource>(
    () => PhotosLocalDataSourceImpl(getIt<AppDatabase>()),
  );
  getIt.registerLazySingleton<PhotosRemoteDataSource>(
    () => PhotosRemoteDataSourceImpl(getIt<Dio>()),
  );
  getIt.registerLazySingleton<PhotoRepository>(
    () => PhotoRepository(
      getIt<PhotosRemoteDataSource>(),
      getIt<PhotosLocalDataSource>(),
    ),
  );
  getIt.registerFactory<PhotosBloc>(() => PhotosBloc(getIt<PhotoRepository>()));

  // Features - Auth & Details
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(getIt<SessionRepository>()),
  );
  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt<AuthRepository>()));
  getIt.registerFactory<PhotoDetailCubit>(
    () => PhotoDetailCubit(getIt<PhotoRepository>()),
  );

  return getIt;
}
