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

import '../features/auth/auth_repository.dart' as _i331;
import '../features/auth/login_cubit.dart' as _i815;
import '../features/photo_detail/photo_detail_cubit.dart' as _i890;
import '../features/photos/photo_repository.dart' as _i553;
import '../features/photos/photos_bloc.dart' as _i757;
import '../features/photos/photos_local_data_source.dart' as _i338;
import '../features/photos/photos_remote_data_source.dart' as _i764;
import '../features/session/session_cubit.dart' as _i358;
import '../features/session/session_local_data_source.dart' as _i670;
import '../features/session/session_repository.dart' as _i66;
import 'injection.dart' as _i464;
import 'network/dio_client.dart' as _i314;
import 'network/network_info.dart' as _i579;
import 'storage/app_database.dart' as _i847;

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
    gh.lazySingleton<_i847.AppDatabase>(() => databaseModule.appDatabase);
    gh.lazySingleton<_i670.SessionLocalDataSource>(
      () => _i670.SessionLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i579.NetworkInfo>(
      () => _i579.NetworkInfoImpl(gh<_i895.Connectivity>()),
    );
    gh.lazySingleton<_i338.PhotosLocalDataSource>(
      () => _i338.PhotosLocalDataSourceImpl(gh<_i847.AppDatabase>()),
    );
    gh.lazySingleton<_i66.SessionRepository>(
      () => _i66.SessionRepository(gh<_i670.SessionLocalDataSource>()),
    );
    gh.lazySingleton<_i358.SessionCubit>(
      () => _i358.SessionCubit(gh<_i66.SessionRepository>()),
    );
    gh.lazySingleton<_i331.AuthRepository>(
      () => _i331.AuthRepository(gh<_i66.SessionRepository>()),
    );
    gh.lazySingleton<_i361.Dio>(() => dioModule.dio(gh<_i579.NetworkInfo>()));
    gh.factory<_i815.LoginCubit>(
      () => _i815.LoginCubit(gh<_i331.AuthRepository>()),
    );
    gh.lazySingleton<_i764.PhotosRemoteDataSource>(
      () => _i764.PhotosRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i553.PhotoRepository>(
      () => _i553.PhotoRepository(
        gh<_i764.PhotosRemoteDataSource>(),
        gh<_i338.PhotosLocalDataSource>(),
      ),
    );
    gh.factory<_i890.PhotoDetailCubit>(
      () => _i890.PhotoDetailCubit(gh<_i553.PhotoRepository>()),
    );
    gh.factory<_i757.PhotosBloc>(
      () => _i757.PhotosBloc(gh<_i553.PhotoRepository>()),
    );
    return this;
  }
}

class _$ExternalModule extends _i464.ExternalModule {}

class _$DatabaseModule extends _i847.DatabaseModule {}

class _$DioModule extends _i314.DioModule {}
