import 'package:json_annotation/json_annotation.dart';

part 'src_dto.g.dart';

@JsonSerializable()
class SrcDto {
  const SrcDto({
    required this.original,
    required this.large2x,
    required this.large,
    required this.medium,
    required this.small,
    required this.portrait,
    required this.landscape,
    required this.tiny,
  });

  factory SrcDto.fromJson(Map<String, dynamic> json) => _$SrcDtoFromJson(json);
  Map<String, dynamic> toJson() => _$SrcDtoToJson(this);

  final String original;
  final String large2x;
  final String large;
  final String medium;
  final String small;
  final String portrait;
  final String landscape;
  final String tiny;
}
