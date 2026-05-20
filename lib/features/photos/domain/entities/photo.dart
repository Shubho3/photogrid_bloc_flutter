import 'package:freezed_annotation/freezed_annotation.dart';

import 'photo_src.dart';

part 'photo.freezed.dart';

@freezed
abstract class Photo with _$Photo {
  const factory Photo({
    required int id,
    required int width,
    required int height,
    required String url,
    required String photographer,
    required String photographerUrl,
    required int photographerId,
    required String avgColor,
    required String alt,
    required PhotoSrc src,
  }) = _Photo;

  const Photo._();

  String get thumbnailUrl => src.medium;
  String get fullUrl => src.large2x;
  double get aspectRatio => height == 0 ? 1 : width / height;
}
