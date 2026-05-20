import 'package:json_annotation/json_annotation.dart';

import 'photo_dto.dart';

part 'curated_response_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class CuratedResponseDto {
  const CuratedResponseDto({
    required this.page,
    required this.perPage,
    required this.photos,
    required this.totalResults,
    this.nextPage,
    this.prevPage,
  });

  factory CuratedResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CuratedResponseDtoFromJson(json);
  Map<String, dynamic> toJson() => _$CuratedResponseDtoToJson(this);

  final int page;
  @JsonKey(name: 'per_page')
  final int perPage;
  final List<PhotoDto> photos;
  @JsonKey(name: 'total_results')
  final int totalResults;
  @JsonKey(name: 'next_page')
  final String? nextPage;
  @JsonKey(name: 'prev_page')
  final String? prevPage;
}
