// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'curated_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CuratedResponseDto _$CuratedResponseDtoFromJson(Map<String, dynamic> json) =>
    CuratedResponseDto(
      page: (json['page'] as num).toInt(),
      perPage: (json['per_page'] as num).toInt(),
      photos: (json['photos'] as List<dynamic>)
          .map((e) => PhotoDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalResults: (json['total_results'] as num).toInt(),
      nextPage: json['next_page'] as String?,
      prevPage: json['prev_page'] as String?,
    );

Map<String, dynamic> _$CuratedResponseDtoToJson(CuratedResponseDto instance) =>
    <String, dynamic>{
      'page': instance.page,
      'per_page': instance.perPage,
      'photos': instance.photos.map((e) => e.toJson()).toList(),
      'total_results': instance.totalResults,
      'next_page': instance.nextPage,
      'prev_page': instance.prevPage,
    };
