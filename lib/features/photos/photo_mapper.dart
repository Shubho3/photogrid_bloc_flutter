import '../../core/storage/app_database.dart';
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

  PhotoRow toRow({required int page, required int position}) => PhotoRow(
        id: id,
        width: width,
        height: height,
        url: url,
        photographer: photographer,
        photographerUrl: photographerUrl,
        photographerId: photographerId,
        avgColor: avgColor,
        alt: alt,
        srcOriginal: src.original,
        srcLarge2x: src.large2x,
        srcLarge: src.large,
        srcMedium: src.medium,
        srcSmall: src.small,
        srcPortrait: src.portrait,
        srcLandscape: src.landscape,
        srcTiny: src.tiny,
        page: page,
        position: position,
      );
}

extension PhotoRowMapper on PhotoRow {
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
    src: PhotoSrc(
      original: srcOriginal,
      large2x: srcLarge2x,
      large: srcLarge,
      medium: srcMedium,
      small: srcSmall,
      portrait: srcPortrait,
      landscape: srcLandscape,
      tiny: srcTiny,
    ),
  );
}
