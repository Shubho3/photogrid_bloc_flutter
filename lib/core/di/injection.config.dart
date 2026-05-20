// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/auth/data/repositories/auth_repository_impl.dart'
    as _i153;
import '../../features/auth/domain/repositories/auth_repository.dart' as _i787;
import '../../features/auth/domain/usecases/login_usecase.dart' as _i188;
import '../../features/auth/presentation/bloc/login/login_bloc.dart' as _i208;
import '../../features/photo_detail/domain/usecases/fetch_photo_usecase.dart'
    as _i454;
import '../../features/photo_detail/domain/usecases/watch_photo_usecase.dart'
    as _i906;
import '../../features/photo_detail/presentation/bloc/photo_detail_bloc.dart'
    as _i269;
import '../../features/photos/data/datasources/photos_local_data_source.dart'
    as _i551;
import '../../features/photos/data/datasources/photos_remote_data_source.dart'
    as _i483;
import '../../features/photos/data/repositories/photo_repository_impl.dart'
    as _i972;
import '../../features/photos/domain/repositories/photo_repository.dart'
    as _i551;
import '../../features/photos/domain/usecases/fetch_photo_page_usecase.dart'
    as _i682;
import '../../features/photos/domain/usecases/watch_cached_photos_usecase.dart'
    as _i1047;
import '../../features/photos/presentation/bloc/photos_bloc.dart' as _i938;
import '../../features/session/data/datasources/session_local_data_source.dart'
    as _i751;
import '../../features/session/data/repositories/session_repository_impl.dart'
    as _i1021;
import '../../features/session/domain/repositories/session_repository.dart'
    as _i738;
import '../../features/session/domain/usecases/logout_usecase.dart' as _i992;
import '../../features/session/domain/usecases/observe_session_usecase.dart'
    as _i132;
import '../../features/session/presentation/bloc/session_bloc.dart' as _i844;
import '../network/dio_client.dart' as _i667;
import '../network/network_info.dart' as _i932;
import '../storage/app_database.dart' as _i690;
import 'injection.dart' as _i464;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final externalModule = _$ExternalModule();
    final databaseModule = _$DatabaseModule();
    final dioModule = _$DioModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => externalModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i895.Connectivity>(() => externalModule.connectivity);
    gh.lazySingleton<_i690.AppDatabase>(() => databaseModule.appDatabase);
    gh.lazySingleton<_i751.SessionLocalDataSource>(
      () => _i751.SessionLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i932.NetworkInfo>(
      () => _i932.NetworkInfoImpl(gh<_i895.Connectivity>()),
    );
    gh.lazySingleton<_i551.PhotosLocalDataSource>(
      () => _i551.PhotosLocalDataSourceImpl(gh<_i690.AppDatabase>()),
    );
    gh.lazySingleton<_i738.SessionRepository>(
      () => _i1021.SessionRepositoryImpl(gh<_i751.SessionLocalDataSource>()),
    );
    gh.lazySingleton<_i361.Dio>(() => dioModule.dio(gh<_i932.NetworkInfo>()));
    gh.lazySingleton<_i787.AuthRepository>(
      () => _i153.AuthRepositoryImpl(gh<_i738.SessionRepository>()),
    );
    gh.factory<_i992.LogoutUseCase>(
      () => _i992.LogoutUseCase(gh<_i738.SessionRepository>()),
    );
    gh.factory<_i132.ObserveSessionUseCase>(
      () => _i132.ObserveSessionUseCase(gh<_i738.SessionRepository>()),
    );
    gh.lazySingleton<_i483.PhotosRemoteDataSource>(
      () => _i483.PhotosRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.factory<_i188.LoginUseCase>(
      () => _i188.LoginUseCase(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i208.LoginBloc>(
      () => _i208.LoginBloc(gh<_i188.LoginUseCase>()),
    );
    gh.lazySingleton<_i844.SessionBloc>(
      () => _i844.SessionBloc(
        gh<_i132.ObserveSessionUseCase>(),
        gh<_i992.LogoutUseCase>(),
      ),
    );
    gh.lazySingleton<_i551.PhotoRepository>(
      () => _i972.PhotoRepositoryImpl(
        gh<_i483.PhotosRemoteDataSource>(),
        gh<_i551.PhotosLocalDataSource>(),
      ),
    );
    gh.factory<_i454.FetchPhotoUseCase>(
      () => _i454.FetchPhotoUseCase(gh<_i551.PhotoRepository>()),
    );
    gh.factory<_i906.WatchPhotoUseCase>(
      () => _i906.WatchPhotoUseCase(gh<_i551.PhotoRepository>()),
    );
    gh.factory<_i682.FetchPhotoPageUseCase>(
      () => _i682.FetchPhotoPageUseCase(gh<_i551.PhotoRepository>()),
    );
    gh.factory<_i1047.WatchCachedPhotosUseCase>(
      () => _i1047.WatchCachedPhotosUseCase(gh<_i551.PhotoRepository>()),
    );
    gh.factory<_i938.PhotosBloc>(
      () => _i938.PhotosBloc(
        gh<_i682.FetchPhotoPageUseCase>(),
        gh<_i1047.WatchCachedPhotosUseCase>(),
      ),
    );
    gh.factory<_i269.PhotoDetailBloc>(
      () => _i269.PhotoDetailBloc(
        gh<_i454.FetchPhotoUseCase>(),
        gh<_i906.WatchPhotoUseCase>(),
      ),
    );
    return this;
  }
}

class _$ExternalModule extends _i464.ExternalModule {}

class _$DatabaseModule extends _i690.DatabaseModule {}

class _$DioModule extends _i667.DioModule {}
