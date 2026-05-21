import 'photo_dto.dart';

class CuratedResponseDto {
  final int page;
  final int perPage;
  final List<PhotoDto> photos;
  final int totalResults;
  final String? nextPage;
  final String? prevPage;

  const CuratedResponseDto({
    required this.page,
    required this.perPage,
    required this.photos,
    required this.totalResults,
    this.nextPage,
    this.prevPage,
  });

  factory CuratedResponseDto.fromJson(Map<String, dynamic> json) {
    return CuratedResponseDto(
      page: json['page'] as int,
      perPage: json['per_page'] as int,
      photos: (json['photos'] as List<dynamic>)
          .map((e) => PhotoDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalResults: json['total_results'] as int,
      nextPage: json['next_page'] as String?,
      prevPage: json['prev_page'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'per_page': perPage,
      'photos': photos.map((e) => e.toJson()).toList(),
      'total_results': totalResults,
      'next_page': nextPage,
      'prev_page': prevPage,
    };
  }
}
