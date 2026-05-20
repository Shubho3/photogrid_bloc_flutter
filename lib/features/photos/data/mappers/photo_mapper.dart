import 'package:drift/drift.dart';

import '../../../../core/storage/app_database.dart';
import '../../domain/entities/photo.dart';
import '../../domain/entities/photo_src.dart';
import '../dtos/photo_dto.dart';
import '../dtos/src_dto.dart';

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

  PhotosCompanion toCompanion({required int page, required int position}) =>
      PhotosCompanion(
        id: Value(id),
        width: Value(width),
        height: Value(height),
        url: Value(url),
        photographer: Value(photographer),
        photographerUrl: Value(photographerUrl),
        photographerId: Value(photographerId),
        avgColor: Value(avgColor),
        alt: Value(alt),
        srcOriginal: Value(src.original),
        srcLarge2x: Value(src.large2x),
        srcLarge: Value(src.large),
        srcMedium: Value(src.medium),
        srcSmall: Value(src.small),
        srcPortrait: Value(src.portrait),
        srcLandscape: Value(src.landscape),
        srcTiny: Value(src.tiny),
        page: Value(page),
        position: Value(position),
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
