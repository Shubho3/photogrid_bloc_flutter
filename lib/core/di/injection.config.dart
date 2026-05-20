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

import '../../features/auth/bloc/login_cubit.dart' as _i175;
import '../../features/auth/data/auth_repository.dart' as _i726;
import '../../features/photo_detail/bloc/photo_detail_cubit.dart' as _i646;
import '../../features/photos/bloc/photos_bloc.dart' as _i428;
import '../../features/photos/data/photo_repository.dart' as _i66;
import '../../features/photos/data/photos_local_data_source.dart' as _i608;
import '../../features/photos/data/photos_remote_data_source.dart' as _i953;
import '../../features/session/bloc/session_cubit.dart' as _i739;
import '../../features/session/data/session_local_data_source.dart' as _i941;
import '../../features/session/data/session_repository.dart' as _i616;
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
    gh.lazySingleton<_i941.SessionLocalDataSource>(
      () => _i941.SessionLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i616.SessionRepository>(
      () => _i616.SessionRepository(gh<_i941.SessionLocalDataSource>()),
    );
    gh.lazySingleton<_i932.NetworkInfo>(
      () => _i932.NetworkInfoImpl(gh<_i895.Connectivity>()),
    );
    gh.lazySingleton<_i726.AuthRepository>(
      () => _i726.AuthRepository(gh<_i616.SessionRepository>()),
    );
    gh.lazySingleton<_i608.PhotosLocalDataSource>(
      () => _i608.PhotosLocalDataSourceImpl(gh<_i690.AppDatabase>()),
    );
    gh.lazySingleton<_i739.SessionCubit>(
      () => _i739.SessionCubit(gh<_i616.SessionRepository>()),
    );
    gh.factory<_i175.LoginCubit>(
      () => _i175.LoginCubit(gh<_i726.AuthRepository>()),
    );
    gh.lazySingleton<_i361.Dio>(() => dioModule.dio(gh<_i932.NetworkInfo>()));
    gh.lazySingleton<_i953.PhotosRemoteDataSource>(
      () => _i953.PhotosRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i66.PhotoRepository>(
      () => _i66.PhotoRepository(
        gh<_i953.PhotosRemoteDataSource>(),
        gh<_i608.PhotosLocalDataSource>(),
      ),
    );
    gh.factory<_i646.PhotoDetailCubit>(
      () => _i646.PhotoDetailCubit(gh<_i66.PhotoRepository>()),
    );
    gh.factory<_i428.PhotosBloc>(
      () => _i428.PhotosBloc(gh<_i66.PhotoRepository>()),
    );
    return this;
  }
}

class _$ExternalModule extends _i464.ExternalModule {}

class _$DatabaseModule extends _i690.DatabaseModule {}

class _$DioModule extends _i667.DioModule {}
