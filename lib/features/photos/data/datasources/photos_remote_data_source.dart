import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/api_constants.dart';
import '../dtos/curated_response_dto.dart';
import '../dtos/photo_dto.dart';

abstract class PhotosRemoteDataSource {
  Future<CuratedResponseDto> getCuratedPhotos({
    required int page,
    int perPage = ApiConstants.pagingPageSize,
  });

  Future<PhotoDto> getPhotoById(int id);
}

@LazySingleton(as: PhotosRemoteDataSource)
class PhotosRemoteDataSourceImpl implements PhotosRemoteDataSource {
  PhotosRemoteDataSourceImpl(this._dio);
  final Dio _dio;

  @override
  Future<CuratedResponseDto> getCuratedPhotos({
    required int page,
    int perPage = ApiConstants.pagingPageSize,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConstants.curatedEndpoint,
      queryParameters: {'page': page, 'per_page': perPage},
    );
    return CuratedResponseDto.fromJson(response.data!);
  }

  @override
  Future<PhotoDto> getPhotoById(int id) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '${ApiConstants.photoByIdEndpoint}/$id',
    );
    return PhotoDto.fromJson(response.data!);
  }
}
