import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/storage/app_database.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/photo.dart';
import '../../domain/repositories/photo_repository.dart';
import '../datasources/photos_local_data_source.dart';
import '../datasources/photos_remote_data_source.dart';
import '../mappers/photo_mapper.dart';

@LazySingleton(as: PhotoRepository)
class PhotoRepositoryImpl implements PhotoRepository {
  PhotoRepositoryImpl(this._remote, this._local);

  final PhotosRemoteDataSource _remote;
  final PhotosLocalDataSource _local;

  @override
  Stream<List<Photo>> watchCachedPhotos() => _local
      .watchAllPhotos()
      .map((rows) => rows.map((r) => r.toDomain()).toList(growable: false));

  @override
  Stream<Photo?> watchPhotoById(int id) =>
      _local.watchPhotoById(id).map((r) => r?.toDomain());

  @override
  Future<Result<PageResult, Failure>> fetchPage({
    required int page,
    bool clearCacheFirst = false,
  }) async {
    try {
      if (clearCacheFirst) {
        await _local.clearAll();
      }
      final response = await _remote.getCuratedPhotos(page: page);
      final companions = <PhotosCompanion>[
        for (var i = 0; i < response.photos.length; i++)
          response.photos[i].toCompanion(page: page, position: i),
      ];
      await _local.insertPhotos(companions);

      final hasReachedEnd =
          response.nextPage == null || response.photos.isEmpty;
      return Ok(
        PageResult(
          photos: response.photos
              .map((p) => p.toDomain())
              .toList(growable: false),
          hasReachedEnd: hasReachedEnd,
        ),
      );
    } on DioException catch (e) {
      return Err(_mapDioError(e));
    } catch (e) {
      return Err(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<Photo, Failure>> fetchPhotoById(int id) async {
    final cached = await _local.getPhotoById(id);
    if (cached != null) {
      _refreshPhotoInBackground(id);
      return Ok(cached.toDomain());
    }
    try {
      final dto = await _remote.getPhotoById(id);
      await _local.upsertPhoto(dto.toCompanion(page: 0, position: 0));
      return Ok(dto.toDomain());
    } on DioException catch (e) {
      return Err(_mapDioError(e));
    } catch (e) {
      return Err(UnknownFailure(e.toString()));
    }
  }

  Future<void> _refreshPhotoInBackground(int id) async {
    try {
      final dto = await _remote.getPhotoById(id);
      await _local.upsertPhoto(dto.toCompanion(page: 0, position: 0));
    } catch (_) {
      // background refresh — ignore errors
    }
  }

  @override
  Future<void> clearCache() => _local.clearAll();

  Failure _mapDioError(DioException e) {
    if (e.error is NoConnectivityException) {
      return const NetworkFailure();
    }
    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return const NetworkFailure('Connection error. Please try again.');
    }
    final status = e.response?.statusCode;
    if (status == 401 || status == 403) {
      return const UnauthorizedFailure('Unauthorized API access');
    }
    return ServerFailure(
      message: e.message ?? 'Server error',
      statusCode: status,
    );
  }
}
