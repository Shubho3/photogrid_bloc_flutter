import 'photo_dto.dart';
import 'src_dto.dart';
import 'photo.dart';
import 'photo_src.dart';

extension SrcDtoMapper on SrcDto {
  PhotoSrc toDomain() => PhotoSrc(
    original: original,
    large2x: large2x,
    large: large,
    medium: medium,
    small: small,
    portrait: portrait,
    landscape: landscape,
    tiny: tiny,
  );
}

extension PhotoDtoMapper on PhotoDto {
  Photo toDomain() => Photo(
    id: id,
    width: width,
    height: height,
    url: url,
    photographer: photographer,
    photographerUrl: photographerUrl,
    photographerId: photographerId,
    avgColor: avgColor,
    alt: alt,
    src: src.toDomain(),
  );
}
