import 'photo_src.dart';

class Photo {
  final int id;
  final int width;
  final int height;
  final String url;
  final String photographer;
  final String photographerUrl;
  final int photographerId;
  final String avgColor;
  final String alt;
  final PhotoSrc src;

  const Photo({
    required this.id,
    required this.width,
    required this.height,
    required this.url,
    required this.photographer,
    required this.photographerUrl,
    required this.photographerId,
    required this.avgColor,
    required this.alt,
    required this.src,
  });

  String get thumbnailUrl => src.medium;
  String get fullUrl => src.large2x;
  double get aspectRatio => height == 0 ? 1 : width / height;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Photo &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          width == other.width &&
          height == other.height &&
          url == other.url &&
          photographer == other.photographer &&
          photographerUrl == other.photographerUrl &&
          photographerId == other.photographerId &&
          avgColor == other.avgColor &&
          alt == other.alt &&
          src == other.src;

  @override
  int get hashCode =>
      id.hashCode ^
      width.hashCode ^
      height.hashCode ^
      url.hashCode ^
      photographer.hashCode ^
      photographerUrl.hashCode ^
      photographerId.hashCode ^
      avgColor.hashCode ^
      alt.hashCode ^
      src.hashCode;

  Photo copyWith({
    int? id,
    int? width,
    int? height,
    String? url,
    String? photographer,
    String? photographerUrl,
    int? photographerId,
    String? avgColor,
    String? alt,
    PhotoSrc? src,
  }) {
    return Photo(
      id: id ?? this.id,
      width: width ?? this.width,
      height: height ?? this.height,
      url: url ?? this.url,
      photographer: photographer ?? this.photographer,
      photographerUrl: photographerUrl ?? this.photographerUrl,
      photographerId: photographerId ?? this.photographerId,
      avgColor: avgColor ?? this.avgColor,
      alt: alt ?? this.alt,
      src: src ?? this.src,
    );
  }
}
