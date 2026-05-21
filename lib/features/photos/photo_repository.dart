import 'package:dio/dio.dart';

import '../../core/exceptions.dart';
import '../../core/failures.dart';
import '../../core/utils/result.dart';
import 'photo_mapper.dart';
import 'photo.dart';
import 'photos_remote_data_source.dart';

class PhotoRepository {
  PhotoRepository(this._remote);

  final PhotosRemoteDataSource _remote;

  Future<Result<List<Photo>, Failure>> fetchPhotos() async {
    try {
      final response = await _remote.getCuratedPhotos(page: 1);
      final photos = response.photos
          .map((p) => p.toDomain())
          .toList(growable: false);
      return Ok(photos);
    } on DioException catch (e) {
      return Err(_mapDioError(e));
    } catch (e) {
      return Err(UnknownFailure(e.toString()));
    }
  }

  Future<Result<Photo, Failure>> fetchPhotoById(int id) async {
    try {
      final dto = await _remote.getPhotoById(id);
      return Ok(dto.toDomain());
    } on DioException catch (e) {
      return Err(_mapDioError(e));
    } catch (e) {
      return Err(UnknownFailure(e.toString()));
    }
  }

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
