class PhotoSrc {
  final String original;
  final String large2x;
  final String large;
  final String medium;
  final String small;
  final String portrait;
  final String landscape;
  final String tiny;

  const PhotoSrc({
    required this.original,
    required this.large2x,
    required this.large,
    required this.medium,
    required this.small,
    required this.portrait,
    required this.landscape,
    required this.tiny,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PhotoSrc &&
          runtimeType == other.runtimeType &&
          original == other.original &&
          large2x == other.large2x &&
          large == other.large &&
          medium == other.medium &&
          small == other.small &&
          portrait == other.portrait &&
          landscape == other.landscape &&
          tiny == other.tiny;

  @override
  int get hashCode =>
      original.hashCode ^
      large2x.hashCode ^
      large.hashCode ^
      medium.hashCode ^
      small.hashCode ^
      portrait.hashCode ^
      landscape.hashCode ^
      tiny.hashCode;

  PhotoSrc copyWith({
    String? original,
    String? large2x,
    String? large,
    String? medium,
    String? small,
    String? portrait,
    String? landscape,
    String? tiny,
  }) {
    return PhotoSrc(
      original: original ?? this.original,
      large2x: large2x ?? this.large2x,
      large: large ?? this.large,
      medium: medium ?? this.medium,
      small: small ?? this.small,
      portrait: portrait ?? this.portrait,
      landscape: landscape ?? this.landscape,
      tiny: tiny ?? this.tiny,
    );
  }
}
