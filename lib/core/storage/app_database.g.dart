// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PhotosTable extends Photos with TableInfo<$PhotosTable, PhotoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _widthMeta = const VerificationMeta('width');
  @override
  late final GeneratedColumn<int> width = GeneratedColumn<int>(
    'width',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<int> height = GeneratedColumn<int>(
    'height',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _photographerMeta = const VerificationMeta(
    'photographer',
  );
  @override
  late final GeneratedColumn<String> photographer = GeneratedColumn<String>(
    'photographer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _photographerUrlMeta = const VerificationMeta(
    'photographerUrl',
  );
  @override
  late final GeneratedColumn<String> photographerUrl = GeneratedColumn<String>(
    'photographer_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _photographerIdMeta = const VerificationMeta(
    'photographerId',
  );
  @override
  late final GeneratedColumn<int> photographerId = GeneratedColumn<int>(
    'photographer_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avgColorMeta = const VerificationMeta(
    'avgColor',
  );
  @override
  late final GeneratedColumn<String> avgColor = GeneratedColumn<String>(
    'avg_color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _altMeta = const VerificationMeta('alt');
  @override
  late final GeneratedColumn<String> alt = GeneratedColumn<String>(
    'alt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _srcOriginalMeta = const VerificationMeta(
    'srcOriginal',
  );
  @override
  late final GeneratedColumn<String> srcOriginal = GeneratedColumn<String>(
    'src_original',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _srcLarge2xMeta = const VerificationMeta(
    'srcLarge2x',
  );
  @override
  late final GeneratedColumn<String> srcLarge2x = GeneratedColumn<String>(
    'src_large2x',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _srcLargeMeta = const VerificationMeta(
    'srcLarge',
  );
  @override
  late final GeneratedColumn<String> srcLarge = GeneratedColumn<String>(
    'src_large',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _srcMediumMeta = const VerificationMeta(
    'srcMedium',
  );
  @override
  late final GeneratedColumn<String> srcMedium = GeneratedColumn<String>(
    'src_medium',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _srcSmallMeta = const VerificationMeta(
    'srcSmall',
  );
  @override
  late final GeneratedColumn<String> srcSmall = GeneratedColumn<String>(
    'src_small',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _srcPortraitMeta = const VerificationMeta(
    'srcPortrait',
  );
  @override
  late final GeneratedColumn<String> srcPortrait = GeneratedColumn<String>(
    'src_portrait',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _srcLandscapeMeta = const VerificationMeta(
    'srcLandscape',
  );
  @override
  late final GeneratedColumn<String> srcLandscape = GeneratedColumn<String>(
    'src_landscape',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _srcTinyMeta = const VerificationMeta(
    'srcTiny',
  );
  @override
  late final GeneratedColumn<String> srcTiny = GeneratedColumn<String>(
    'src_tiny',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pageMeta = const VerificationMeta('page');
  @override
  late final GeneratedColumn<int> page = GeneratedColumn<int>(
    'page',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    width,
    height,
    url,
    photographer,
    photographerUrl,
    photographerId,
    avgColor,
    alt,
    srcOriginal,
    srcLarge2x,
    srcLarge,
    srcMedium,
    srcSmall,
    srcPortrait,
    srcLandscape,
    srcTiny,
    page,
    position,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<PhotoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('width')) {
      context.handle(
        _widthMeta,
        width.isAcceptableOrUnknown(data['width']!, _widthMeta),
      );
    } else if (isInserting) {
      context.missing(_widthMeta);
    }
    if (data.containsKey('height')) {
      context.handle(
        _heightMeta,
        height.isAcceptableOrUnknown(data['height']!, _heightMeta),
      );
    } else if (isInserting) {
      context.missing(_heightMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('photographer')) {
      context.handle(
        _photographerMeta,
        photographer.isAcceptableOrUnknown(
          data['photographer']!,
          _photographerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_photographerMeta);
    }
    if (data.containsKey('photographer_url')) {
      context.handle(
        _photographerUrlMeta,
        photographerUrl.isAcceptableOrUnknown(
          data['photographer_url']!,
          _photographerUrlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_photographerUrlMeta);
    }
    if (data.containsKey('photographer_id')) {
      context.handle(
        _photographerIdMeta,
        photographerId.isAcceptableOrUnknown(
          data['photographer_id']!,
          _photographerIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_photographerIdMeta);
    }
    if (data.containsKey('avg_color')) {
      context.handle(
        _avgColorMeta,
        avgColor.isAcceptableOrUnknown(data['avg_color']!, _avgColorMeta),
      );
    } else if (isInserting) {
      context.missing(_avgColorMeta);
    }
    if (data.containsKey('alt')) {
      context.handle(
        _altMeta,
        alt.isAcceptableOrUnknown(data['alt']!, _altMeta),
      );
    } else if (isInserting) {
      context.missing(_altMeta);
    }
    if (data.containsKey('src_original')) {
      context.handle(
        _srcOriginalMeta,
        srcOriginal.isAcceptableOrUnknown(
          data['src_original']!,
          _srcOriginalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_srcOriginalMeta);
    }
    if (data.containsKey('src_large2x')) {
      context.handle(
        _srcLarge2xMeta,
        srcLarge2x.isAcceptableOrUnknown(data['src_large2x']!, _srcLarge2xMeta),
      );
    } else if (isInserting) {
      context.missing(_srcLarge2xMeta);
    }
    if (data.containsKey('src_large')) {
      context.handle(
        _srcLargeMeta,
        srcLarge.isAcceptableOrUnknown(data['src_large']!, _srcLargeMeta),
      );
    } else if (isInserting) {
      context.missing(_srcLargeMeta);
    }
    if (data.containsKey('src_medium')) {
      context.handle(
        _srcMediumMeta,
        srcMedium.isAcceptableOrUnknown(data['src_medium']!, _srcMediumMeta),
      );
    } else if (isInserting) {
      context.missing(_srcMediumMeta);
    }
    if (data.containsKey('src_small')) {
      context.handle(
        _srcSmallMeta,
        srcSmall.isAcceptableOrUnknown(data['src_small']!, _srcSmallMeta),
      );
    } else if (isInserting) {
      context.missing(_srcSmallMeta);
    }
    if (data.containsKey('src_portrait')) {
      context.handle(
        _srcPortraitMeta,
        srcPortrait.isAcceptableOrUnknown(
          data['src_portrait']!,
          _srcPortraitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_srcPortraitMeta);
    }
    if (data.containsKey('src_landscape')) {
      context.handle(
        _srcLandscapeMeta,
        srcLandscape.isAcceptableOrUnknown(
          data['src_landscape']!,
          _srcLandscapeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_srcLandscapeMeta);
    }
    if (data.containsKey('src_tiny')) {
      context.handle(
        _srcTinyMeta,
        srcTiny.isAcceptableOrUnknown(data['src_tiny']!, _srcTinyMeta),
      );
    } else if (isInserting) {
      context.missing(_srcTinyMeta);
    }
    if (data.containsKey('page')) {
      context.handle(
        _pageMeta,
        page.isAcceptableOrUnknown(data['page']!, _pageMeta),
      );
    } else if (isInserting) {
      context.missing(_pageMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PhotoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PhotoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      width: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}width'],
      )!,
      height: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}height'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      photographer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photographer'],
      )!,
      photographerUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photographer_url'],
      )!,
      photographerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}photographer_id'],
      )!,
      avgColor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avg_color'],
      )!,
      alt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alt'],
      )!,
      srcOriginal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}src_original'],
      )!,
      srcLarge2x: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}src_large2x'],
      )!,
      srcLarge: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}src_large'],
      )!,
      srcMedium: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}src_medium'],
      )!,
      srcSmall: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}src_small'],
      )!,
      srcPortrait: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}src_portrait'],
      )!,
      srcLandscape: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}src_landscape'],
      )!,
      srcTiny: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}src_tiny'],
      )!,
      page: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}page'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  $PhotosTable createAlias(String alias) {
    return $PhotosTable(attachedDatabase, alias);
  }
}

class PhotoRow extends DataClass implements Insertable<PhotoRow> {
  final int id;
  final int width;
  final int height;
  final String url;
  final String photographer;
  final String photographerUrl;
  final int photographerId;
  final String avgColor;
  final String alt;
  final String srcOriginal;
  final String srcLarge2x;
  final String srcLarge;
  final String srcMedium;
  final String srcSmall;
  final String srcPortrait;
  final String srcLandscape;
  final String srcTiny;
  final int page;
  final int position;
  const PhotoRow({
    required this.id,
    required this.width,
    required this.height,
    required this.url,
    required this.photographer,
    required this.photographerUrl,
    required this.photographerId,
    required this.avgColor,
    required this.alt,
    required this.srcOriginal,
    required this.srcLarge2x,
    required this.srcLarge,
    required this.srcMedium,
    required this.srcSmall,
    required this.srcPortrait,
    required this.srcLandscape,
    required this.srcTiny,
    required this.page,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['width'] = Variable<int>(width);
    map['height'] = Variable<int>(height);
    map['url'] = Variable<String>(url);
    map['photographer'] = Variable<String>(photographer);
    map['photographer_url'] = Variable<String>(photographerUrl);
    map['photographer_id'] = Variable<int>(photographerId);
    map['avg_color'] = Variable<String>(avgColor);
    map['alt'] = Variable<String>(alt);
    map['src_original'] = Variable<String>(srcOriginal);
    map['src_large2x'] = Variable<String>(srcLarge2x);
    map['src_large'] = Variable<String>(srcLarge);
    map['src_medium'] = Variable<String>(srcMedium);
    map['src_small'] = Variable<String>(srcSmall);
    map['src_portrait'] = Variable<String>(srcPortrait);
    map['src_landscape'] = Variable<String>(srcLandscape);
    map['src_tiny'] = Variable<String>(srcTiny);
    map['page'] = Variable<int>(page);
    map['position'] = Variable<int>(position);
    return map;
  }

  PhotosCompanion toCompanion(bool nullToAbsent) {
    return PhotosCompanion(
      id: Value(id),
      width: Value(width),
      height: Value(height),
      url: Value(url),
      photographer: Value(photographer),
      photographerUrl: Value(photographerUrl),
      photographerId: Value(photographerId),
      avgColor: Value(avgColor),
      alt: Value(alt),
      srcOriginal: Value(srcOriginal),
      srcLarge2x: Value(srcLarge2x),
      srcLarge: Value(srcLarge),
      srcMedium: Value(srcMedium),
      srcSmall: Value(srcSmall),
      srcPortrait: Value(srcPortrait),
      srcLandscape: Value(srcLandscape),
      srcTiny: Value(srcTiny),
      page: Value(page),
      position: Value(position),
    );
  }

  factory PhotoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PhotoRow(
      id: serializer.fromJson<int>(json['id']),
      width: serializer.fromJson<int>(json['width']),
      height: serializer.fromJson<int>(json['height']),
      url: serializer.fromJson<String>(json['url']),
      photographer: serializer.fromJson<String>(json['photographer']),
      photographerUrl: serializer.fromJson<String>(json['photographerUrl']),
      photographerId: serializer.fromJson<int>(json['photographerId']),
      avgColor: serializer.fromJson<String>(json['avgColor']),
      alt: serializer.fromJson<String>(json['alt']),
      srcOriginal: serializer.fromJson<String>(json['srcOriginal']),
      srcLarge2x: serializer.fromJson<String>(json['srcLarge2x']),
      srcLarge: serializer.fromJson<String>(json['srcLarge']),
      srcMedium: serializer.fromJson<String>(json['srcMedium']),
      srcSmall: serializer.fromJson<String>(json['srcSmall']),
      srcPortrait: serializer.fromJson<String>(json['srcPortrait']),
      srcLandscape: serializer.fromJson<String>(json['srcLandscape']),
      srcTiny: serializer.fromJson<String>(json['srcTiny']),
      page: serializer.fromJson<int>(json['page']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'width': serializer.toJson<int>(width),
      'height': serializer.toJson<int>(height),
      'url': serializer.toJson<String>(url),
      'photographer': serializer.toJson<String>(photographer),
      'photographerUrl': serializer.toJson<String>(photographerUrl),
      'photographerId': serializer.toJson<int>(photographerId),
      'avgColor': serializer.toJson<String>(avgColor),
      'alt': serializer.toJson<String>(alt),
      'srcOriginal': serializer.toJson<String>(srcOriginal),
      'srcLarge2x': serializer.toJson<String>(srcLarge2x),
      'srcLarge': serializer.toJson<String>(srcLarge),
      'srcMedium': serializer.toJson<String>(srcMedium),
      'srcSmall': serializer.toJson<String>(srcSmall),
      'srcPortrait': serializer.toJson<String>(srcPortrait),
      'srcLandscape': serializer.toJson<String>(srcLandscape),
      'srcTiny': serializer.toJson<String>(srcTiny),
      'page': serializer.toJson<int>(page),
      'position': serializer.toJson<int>(position),
    };
  }

  PhotoRow copyWith({
    int? id,
    int? width,
    int? height,
    String? url,
    String? photographer,
    String? photographerUrl,
    int? photographerId,
    String? avgColor,
    String? alt,
    String? srcOriginal,
    String? srcLarge2x,
    String? srcLarge,
    String? srcMedium,
    String? srcSmall,
    String? srcPortrait,
    String? srcLandscape,
    String? srcTiny,
    int? page,
    int? position,
  }) => PhotoRow(
    id: id ?? this.id,
    width: width ?? this.width,
    height: height ?? this.height,
    url: url ?? this.url,
    photographer: photographer ?? this.photographer,
    photographerUrl: photographerUrl ?? this.photographerUrl,
    photographerId: photographerId ?? this.photographerId,
    avgColor: avgColor ?? this.avgColor,
    alt: alt ?? this.alt,
    srcOriginal: srcOriginal ?? this.srcOriginal,
    srcLarge2x: srcLarge2x ?? this.srcLarge2x,
    srcLarge: srcLarge ?? this.srcLarge,
    srcMedium: srcMedium ?? this.srcMedium,
    srcSmall: srcSmall ?? this.srcSmall,
    srcPortrait: srcPortrait ?? this.srcPortrait,
    srcLandscape: srcLandscape ?? this.srcLandscape,
    srcTiny: srcTiny ?? this.srcTiny,
    page: page ?? this.page,
    position: position ?? this.position,
  );
  PhotoRow copyWithCompanion(PhotosCompanion data) {
    return PhotoRow(
      id: data.id.present ? data.id.value : this.id,
      width: data.width.present ? data.width.value : this.width,
      height: data.height.present ? data.height.value : this.height,
      url: data.url.present ? data.url.value : this.url,
      photographer: data.photographer.present
          ? data.photographer.value
          : this.photographer,
      photographerUrl: data.photographerUrl.present
          ? data.photographerUrl.value
          : this.photographerUrl,
      photographerId: data.photographerId.present
          ? data.photographerId.value
          : this.photographerId,
      avgColor: data.avgColor.present ? data.avgColor.value : this.avgColor,
      alt: data.alt.present ? data.alt.value : this.alt,
      srcOriginal: data.srcOriginal.present
          ? data.srcOriginal.value
          : this.srcOriginal,
      srcLarge2x: data.srcLarge2x.present
          ? data.srcLarge2x.value
          : this.srcLarge2x,
      srcLarge: data.srcLarge.present ? data.srcLarge.value : this.srcLarge,
      srcMedium: data.srcMedium.present ? data.srcMedium.value : this.srcMedium,
      srcSmall: data.srcSmall.present ? data.srcSmall.value : this.srcSmall,
      srcPortrait: data.srcPortrait.present
          ? data.srcPortrait.value
          : this.srcPortrait,
      srcLandscape: data.srcLandscape.present
          ? data.srcLandscape.value
          : this.srcLandscape,
      srcTiny: data.srcTiny.present ? data.srcTiny.value : this.srcTiny,
      page: data.page.present ? data.page.value : this.page,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PhotoRow(')
          ..write('id: $id, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('url: $url, ')
          ..write('photographer: $photographer, ')
          ..write('photographerUrl: $photographerUrl, ')
          ..write('photographerId: $photographerId, ')
          ..write('avgColor: $avgColor, ')
          ..write('alt: $alt, ')
          ..write('srcOriginal: $srcOriginal, ')
          ..write('srcLarge2x: $srcLarge2x, ')
          ..write('srcLarge: $srcLarge, ')
          ..write('srcMedium: $srcMedium, ')
          ..write('srcSmall: $srcSmall, ')
          ..write('srcPortrait: $srcPortrait, ')
          ..write('srcLandscape: $srcLandscape, ')
          ..write('srcTiny: $srcTiny, ')
          ..write('page: $page, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    width,
    height,
    url,
    photographer,
    photographerUrl,
    photographerId,
    avgColor,
    alt,
    srcOriginal,
    srcLarge2x,
    srcLarge,
    srcMedium,
    srcSmall,
    srcPortrait,
    srcLandscape,
    srcTiny,
    page,
    position,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PhotoRow &&
          other.id == this.id &&
          other.width == this.width &&
          other.height == this.height &&
          other.url == this.url &&
          other.photographer == this.photographer &&
          other.photographerUrl == this.photographerUrl &&
          other.photographerId == this.photographerId &&
          other.avgColor == this.avgColor &&
          other.alt == this.alt &&
          other.srcOriginal == this.srcOriginal &&
          other.srcLarge2x == this.srcLarge2x &&
          other.srcLarge == this.srcLarge &&
          other.srcMedium == this.srcMedium &&
          other.srcSmall == this.srcSmall &&
          other.srcPortrait == this.srcPortrait &&
          other.srcLandscape == this.srcLandscape &&
          other.srcTiny == this.srcTiny &&
          other.page == this.page &&
          other.position == this.position);
}

class PhotosCompanion extends UpdateCompanion<PhotoRow> {
  final Value<int> id;
  final Value<int> width;
  final Value<int> height;
  final Value<String> url;
  final Value<String> photographer;
  final Value<String> photographerUrl;
  final Value<int> photographerId;
  final Value<String> avgColor;
  final Value<String> alt;
  final Value<String> srcOriginal;
  final Value<String> srcLarge2x;
  final Value<String> srcLarge;
  final Value<String> srcMedium;
  final Value<String> srcSmall;
  final Value<String> srcPortrait;
  final Value<String> srcLandscape;
  final Value<String> srcTiny;
  final Value<int> page;
  final Value<int> position;
  const PhotosCompanion({
    this.id = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.url = const Value.absent(),
    this.photographer = const Value.absent(),
    this.photographerUrl = const Value.absent(),
    this.photographerId = const Value.absent(),
    this.avgColor = const Value.absent(),
    this.alt = const Value.absent(),
    this.srcOriginal = const Value.absent(),
    this.srcLarge2x = const Value.absent(),
    this.srcLarge = const Value.absent(),
    this.srcMedium = const Value.absent(),
    this.srcSmall = const Value.absent(),
    this.srcPortrait = const Value.absent(),
    this.srcLandscape = const Value.absent(),
    this.srcTiny = const Value.absent(),
    this.page = const Value.absent(),
    this.position = const Value.absent(),
  });
  PhotosCompanion.insert({
    this.id = const Value.absent(),
    required int width,
    required int height,
    required String url,
    required String photographer,
    required String photographerUrl,
    required int photographerId,
    required String avgColor,
    required String alt,
    required String srcOriginal,
    required String srcLarge2x,
    required String srcLarge,
    required String srcMedium,
    required String srcSmall,
    required String srcPortrait,
    required String srcLandscape,
    required String srcTiny,
    required int page,
    this.position = const Value.absent(),
  }) : width = Value(width),
       height = Value(height),
       url = Value(url),
       photographer = Value(photographer),
       photographerUrl = Value(photographerUrl),
       photographerId = Value(photographerId),
       avgColor = Value(avgColor),
       alt = Value(alt),
       srcOriginal = Value(srcOriginal),
       srcLarge2x = Value(srcLarge2x),
       srcLarge = Value(srcLarge),
       srcMedium = Value(srcMedium),
       srcSmall = Value(srcSmall),
       srcPortrait = Value(srcPortrait),
       srcLandscape = Value(srcLandscape),
       srcTiny = Value(srcTiny),
       page = Value(page);
  static Insertable<PhotoRow> custom({
    Expression<int>? id,
    Expression<int>? width,
    Expression<int>? height,
    Expression<String>? url,
    Expression<String>? photographer,
    Expression<String>? photographerUrl,
    Expression<int>? photographerId,
    Expression<String>? avgColor,
    Expression<String>? alt,
    Expression<String>? srcOriginal,
    Expression<String>? srcLarge2x,
    Expression<String>? srcLarge,
    Expression<String>? srcMedium,
    Expression<String>? srcSmall,
    Expression<String>? srcPortrait,
    Expression<String>? srcLandscape,
    Expression<String>? srcTiny,
    Expression<int>? page,
    Expression<int>? position,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (url != null) 'url': url,
      if (photographer != null) 'photographer': photographer,
      if (photographerUrl != null) 'photographer_url': photographerUrl,
      if (photographerId != null) 'photographer_id': photographerId,
      if (avgColor != null) 'avg_color': avgColor,
      if (alt != null) 'alt': alt,
      if (srcOriginal != null) 'src_original': srcOriginal,
      if (srcLarge2x != null) 'src_large2x': srcLarge2x,
      if (srcLarge != null) 'src_large': srcLarge,
      if (srcMedium != null) 'src_medium': srcMedium,
      if (srcSmall != null) 'src_small': srcSmall,
      if (srcPortrait != null) 'src_portrait': srcPortrait,
      if (srcLandscape != null) 'src_landscape': srcLandscape,
      if (srcTiny != null) 'src_tiny': srcTiny,
      if (page != null) 'page': page,
      if (position != null) 'position': position,
    });
  }

  PhotosCompanion copyWith({
    Value<int>? id,
    Value<int>? width,
    Value<int>? height,
    Value<String>? url,
    Value<String>? photographer,
    Value<String>? photographerUrl,
    Value<int>? photographerId,
    Value<String>? avgColor,
    Value<String>? alt,
    Value<String>? srcOriginal,
    Value<String>? srcLarge2x,
    Value<String>? srcLarge,
    Value<String>? srcMedium,
    Value<String>? srcSmall,
    Value<String>? srcPortrait,
    Value<String>? srcLandscape,
    Value<String>? srcTiny,
    Value<int>? page,
    Value<int>? position,
  }) {
    return PhotosCompanion(
      id: id ?? this.id,
      width: width ?? this.width,
      height: height ?? this.height,
      url: url ?? this.url,
      photographer: photographer ?? this.photographer,
      photographerUrl: photographerUrl ?? this.photographerUrl,
      photographerId: photographerId ?? this.photographerId,
      avgColor: avgColor ?? this.avgColor,
      alt: alt ?? this.alt,
      srcOriginal: srcOriginal ?? this.srcOriginal,
      srcLarge2x: srcLarge2x ?? this.srcLarge2x,
      srcLarge: srcLarge ?? this.srcLarge,
      srcMedium: srcMedium ?? this.srcMedium,
      srcSmall: srcSmall ?? this.srcSmall,
      srcPortrait: srcPortrait ?? this.srcPortrait,
      srcLandscape: srcLandscape ?? this.srcLandscape,
      srcTiny: srcTiny ?? this.srcTiny,
      page: page ?? this.page,
      position: position ?? this.position,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (width.present) {
      map['width'] = Variable<int>(width.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (photographer.present) {
      map['photographer'] = Variable<String>(photographer.value);
    }
    if (photographerUrl.present) {
      map['photographer_url'] = Variable<String>(photographerUrl.value);
    }
    if (photographerId.present) {
      map['photographer_id'] = Variable<int>(photographerId.value);
    }
    if (avgColor.present) {
      map['avg_color'] = Variable<String>(avgColor.value);
    }
    if (alt.present) {
      map['alt'] = Variable<String>(alt.value);
    }
    if (srcOriginal.present) {
      map['src_original'] = Variable<String>(srcOriginal.value);
    }
    if (srcLarge2x.present) {
      map['src_large2x'] = Variable<String>(srcLarge2x.value);
    }
    if (srcLarge.present) {
      map['src_large'] = Variable<String>(srcLarge.value);
    }
    if (srcMedium.present) {
      map['src_medium'] = Variable<String>(srcMedium.value);
    }
    if (srcSmall.present) {
      map['src_small'] = Variable<String>(srcSmall.value);
    }
    if (srcPortrait.present) {
      map['src_portrait'] = Variable<String>(srcPortrait.value);
    }
    if (srcLandscape.present) {
      map['src_landscape'] = Variable<String>(srcLandscape.value);
    }
    if (srcTiny.present) {
      map['src_tiny'] = Variable<String>(srcTiny.value);
    }
    if (page.present) {
      map['page'] = Variable<int>(page.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhotosCompanion(')
          ..write('id: $id, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('url: $url, ')
          ..write('photographer: $photographer, ')
          ..write('photographerUrl: $photographerUrl, ')
          ..write('photographerId: $photographerId, ')
          ..write('avgColor: $avgColor, ')
          ..write('alt: $alt, ')
          ..write('srcOriginal: $srcOriginal, ')
          ..write('srcLarge2x: $srcLarge2x, ')
          ..write('srcLarge: $srcLarge, ')
          ..write('srcMedium: $srcMedium, ')
          ..write('srcSmall: $srcSmall, ')
          ..write('srcPortrait: $srcPortrait, ')
          ..write('srcLandscape: $srcLandscape, ')
          ..write('srcTiny: $srcTiny, ')
          ..write('page: $page, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }
}

class $RemoteKeysTable extends RemoteKeys
    with TableInfo<$RemoteKeysTable, RemoteKeyRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RemoteKeysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _photoIdMeta = const VerificationMeta(
    'photoId',
  );
  @override
  late final GeneratedColumn<int> photoId = GeneratedColumn<int>(
    'photo_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _prevKeyMeta = const VerificationMeta(
    'prevKey',
  );
  @override
  late final GeneratedColumn<int> prevKey = GeneratedColumn<int>(
    'prev_key',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextKeyMeta = const VerificationMeta(
    'nextKey',
  );
  @override
  late final GeneratedColumn<int> nextKey = GeneratedColumn<int>(
    'next_key',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [photoId, prevKey, nextKey];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'remote_keys';
  @override
  VerificationContext validateIntegrity(
    Insertable<RemoteKeyRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('photo_id')) {
      context.handle(
        _photoIdMeta,
        photoId.isAcceptableOrUnknown(data['photo_id']!, _photoIdMeta),
      );
    }
    if (data.containsKey('prev_key')) {
      context.handle(
        _prevKeyMeta,
        prevKey.isAcceptableOrUnknown(data['prev_key']!, _prevKeyMeta),
      );
    }
    if (data.containsKey('next_key')) {
      context.handle(
        _nextKeyMeta,
        nextKey.isAcceptableOrUnknown(data['next_key']!, _nextKeyMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {photoId};
  @override
  RemoteKeyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RemoteKeyRow(
      photoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}photo_id'],
      )!,
      prevKey: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prev_key'],
      ),
      nextKey: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_key'],
      ),
    );
  }

  @override
  $RemoteKeysTable createAlias(String alias) {
    return $RemoteKeysTable(attachedDatabase, alias);
  }
}

class RemoteKeyRow extends DataClass implements Insertable<RemoteKeyRow> {
  final int photoId;
  final int? prevKey;
  final int? nextKey;
  const RemoteKeyRow({required this.photoId, this.prevKey, this.nextKey});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['photo_id'] = Variable<int>(photoId);
    if (!nullToAbsent || prevKey != null) {
      map['prev_key'] = Variable<int>(prevKey);
    }
    if (!nullToAbsent || nextKey != null) {
      map['next_key'] = Variable<int>(nextKey);
    }
    return map;
  }

  RemoteKeysCompanion toCompanion(bool nullToAbsent) {
    return RemoteKeysCompanion(
      photoId: Value(photoId),
      prevKey: prevKey == null && nullToAbsent
          ? const Value.absent()
          : Value(prevKey),
      nextKey: nextKey == null && nullToAbsent
          ? const Value.absent()
          : Value(nextKey),
    );
  }

  factory RemoteKeyRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RemoteKeyRow(
      photoId: serializer.fromJson<int>(json['photoId']),
      prevKey: serializer.fromJson<int?>(json['prevKey']),
      nextKey: serializer.fromJson<int?>(json['nextKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'photoId': serializer.toJson<int>(photoId),
      'prevKey': serializer.toJson<int?>(prevKey),
      'nextKey': serializer.toJson<int?>(nextKey),
    };
  }

  RemoteKeyRow copyWith({
    int? photoId,
    Value<int?> prevKey = const Value.absent(),
    Value<int?> nextKey = const Value.absent(),
  }) => RemoteKeyRow(
    photoId: photoId ?? this.photoId,
    prevKey: prevKey.present ? prevKey.value : this.prevKey,
    nextKey: nextKey.present ? nextKey.value : this.nextKey,
  );
  RemoteKeyRow copyWithCompanion(RemoteKeysCompanion data) {
    return RemoteKeyRow(
      photoId: data.photoId.present ? data.photoId.value : this.photoId,
      prevKey: data.prevKey.present ? data.prevKey.value : this.prevKey,
      nextKey: data.nextKey.present ? data.nextKey.value : this.nextKey,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RemoteKeyRow(')
          ..write('photoId: $photoId, ')
          ..write('prevKey: $prevKey, ')
          ..write('nextKey: $nextKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(photoId, prevKey, nextKey);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RemoteKeyRow &&
          other.photoId == this.photoId &&
          other.prevKey == this.prevKey &&
          other.nextKey == this.nextKey);
}

class RemoteKeysCompanion extends UpdateCompanion<RemoteKeyRow> {
  final Value<int> photoId;
  final Value<int?> prevKey;
  final Value<int?> nextKey;
  const RemoteKeysCompanion({
    this.photoId = const Value.absent(),
    this.prevKey = const Value.absent(),
    this.nextKey = const Value.absent(),
  });
  RemoteKeysCompanion.insert({
    this.photoId = const Value.absent(),
    this.prevKey = const Value.absent(),
    this.nextKey = const Value.absent(),
  });
  static Insertable<RemoteKeyRow> custom({
    Expression<int>? photoId,
    Expression<int>? prevKey,
    Expression<int>? nextKey,
  }) {
    return RawValuesInsertable({
      if (photoId != null) 'photo_id': photoId,
      if (prevKey != null) 'prev_key': prevKey,
      if (nextKey != null) 'next_key': nextKey,
    });
  }

  RemoteKeysCompanion copyWith({
    Value<int>? photoId,
    Value<int?>? prevKey,
    Value<int?>? nextKey,
  }) {
    return RemoteKeysCompanion(
      photoId: photoId ?? this.photoId,
      prevKey: prevKey ?? this.prevKey,
      nextKey: nextKey ?? this.nextKey,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (photoId.present) {
      map['photo_id'] = Variable<int>(photoId.value);
    }
    if (prevKey.present) {
      map['prev_key'] = Variable<int>(prevKey.value);
    }
    if (nextKey.present) {
      map['next_key'] = Variable<int>(nextKey.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RemoteKeysCompanion(')
          ..write('photoId: $photoId, ')
          ..write('prevKey: $prevKey, ')
          ..write('nextKey: $nextKey')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PhotosTable photos = $PhotosTable(this);
  late final $RemoteKeysTable remoteKeys = $RemoteKeysTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [photos, remoteKeys];
}

typedef $$PhotosTableCreateCompanionBuilder =
    PhotosCompanion Function({
      Value<int> id,
      required int width,
      required int height,
      required String url,
      required String photographer,
      required String photographerUrl,
      required int photographerId,
      required String avgColor,
      required String alt,
      required String srcOriginal,
      required String srcLarge2x,
      required String srcLarge,
      required String srcMedium,
      required String srcSmall,
      required String srcPortrait,
      required String srcLandscape,
      required String srcTiny,
      required int page,
      Value<int> position,
    });
typedef $$PhotosTableUpdateCompanionBuilder =
    PhotosCompanion Function({
      Value<int> id,
      Value<int> width,
      Value<int> height,
      Value<String> url,
      Value<String> photographer,
      Value<String> photographerUrl,
      Value<int> photographerId,
      Value<String> avgColor,
      Value<String> alt,
      Value<String> srcOriginal,
      Value<String> srcLarge2x,
      Value<String> srcLarge,
      Value<String> srcMedium,
      Value<String> srcSmall,
      Value<String> srcPortrait,
      Value<String> srcLandscape,
      Value<String> srcTiny,
      Value<int> page,
      Value<int> position,
    });

class $$PhotosTableFilterComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photographer => $composableBuilder(
    column: $table.photographer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photographerUrl => $composableBuilder(
    column: $table.photographerUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get photographerId => $composableBuilder(
    column: $table.photographerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avgColor => $composableBuilder(
    column: $table.avgColor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alt => $composableBuilder(
    column: $table.alt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get srcOriginal => $composableBuilder(
    column: $table.srcOriginal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get srcLarge2x => $composableBuilder(
    column: $table.srcLarge2x,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get srcLarge => $composableBuilder(
    column: $table.srcLarge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get srcMedium => $composableBuilder(
    column: $table.srcMedium,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get srcSmall => $composableBuilder(
    column: $table.srcSmall,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get srcPortrait => $composableBuilder(
    column: $table.srcPortrait,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get srcLandscape => $composableBuilder(
    column: $table.srcLandscape,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get srcTiny => $composableBuilder(
    column: $table.srcTiny,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photographer => $composableBuilder(
    column: $table.photographer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photographerUrl => $composableBuilder(
    column: $table.photographerUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get photographerId => $composableBuilder(
    column: $table.photographerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avgColor => $composableBuilder(
    column: $table.avgColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alt => $composableBuilder(
    column: $table.alt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get srcOriginal => $composableBuilder(
    column: $table.srcOriginal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get srcLarge2x => $composableBuilder(
    column: $table.srcLarge2x,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get srcLarge => $composableBuilder(
    column: $table.srcLarge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get srcMedium => $composableBuilder(
    column: $table.srcMedium,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get srcSmall => $composableBuilder(
    column: $table.srcSmall,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get srcPortrait => $composableBuilder(
    column: $table.srcPortrait,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get srcLandscape => $composableBuilder(
    column: $table.srcLandscape,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get srcTiny => $composableBuilder(
    column: $table.srcTiny,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get width =>
      $composableBuilder(column: $table.width, builder: (column) => column);

  GeneratedColumn<int> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get photographer => $composableBuilder(
    column: $table.photographer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photographerUrl => $composableBuilder(
    column: $table.photographerUrl,
    builder: (column) => column,
  );

  GeneratedColumn<int> get photographerId => $composableBuilder(
    column: $table.photographerId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get avgColor =>
      $composableBuilder(column: $table.avgColor, builder: (column) => column);

  GeneratedColumn<String> get alt =>
      $composableBuilder(column: $table.alt, builder: (column) => column);

  GeneratedColumn<String> get srcOriginal => $composableBuilder(
    column: $table.srcOriginal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get srcLarge2x => $composableBuilder(
    column: $table.srcLarge2x,
    builder: (column) => column,
  );

  GeneratedColumn<String> get srcLarge =>
      $composableBuilder(column: $table.srcLarge, builder: (column) => column);

  GeneratedColumn<String> get srcMedium =>
      $composableBuilder(column: $table.srcMedium, builder: (column) => column);

  GeneratedColumn<String> get srcSmall =>
      $composableBuilder(column: $table.srcSmall, builder: (column) => column);

  GeneratedColumn<String> get srcPortrait => $composableBuilder(
    column: $table.srcPortrait,
    builder: (column) => column,
  );

  GeneratedColumn<String> get srcLandscape => $composableBuilder(
    column: $table.srcLandscape,
    builder: (column) => column,
  );

  GeneratedColumn<String> get srcTiny =>
      $composableBuilder(column: $table.srcTiny, builder: (column) => column);

  GeneratedColumn<int> get page =>
      $composableBuilder(column: $table.page, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);
}

class $$PhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PhotosTable,
          PhotoRow,
          $$PhotosTableFilterComposer,
          $$PhotosTableOrderingComposer,
          $$PhotosTableAnnotationComposer,
          $$PhotosTableCreateCompanionBuilder,
          $$PhotosTableUpdateCompanionBuilder,
          (PhotoRow, BaseReferences<_$AppDatabase, $PhotosTable, PhotoRow>),
          PhotoRow,
          PrefetchHooks Function()
        > {
  $$PhotosTableTableManager(_$AppDatabase db, $PhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> width = const Value.absent(),
                Value<int> height = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<String> photographer = const Value.absent(),
                Value<String> photographerUrl = const Value.absent(),
                Value<int> photographerId = const Value.absent(),
                Value<String> avgColor = const Value.absent(),
                Value<String> alt = const Value.absent(),
                Value<String> srcOriginal = const Value.absent(),
                Value<String> srcLarge2x = const Value.absent(),
                Value<String> srcLarge = const Value.absent(),
                Value<String> srcMedium = const Value.absent(),
                Value<String> srcSmall = const Value.absent(),
                Value<String> srcPortrait = const Value.absent(),
                Value<String> srcLandscape = const Value.absent(),
                Value<String> srcTiny = const Value.absent(),
                Value<int> page = const Value.absent(),
                Value<int> position = const Value.absent(),
              }) => PhotosCompanion(
                id: id,
                width: width,
                height: height,
                url: url,
                photographer: photographer,
                photographerUrl: photographerUrl,
                photographerId: photographerId,
                avgColor: avgColor,
                alt: alt,
                srcOriginal: srcOriginal,
                srcLarge2x: srcLarge2x,
                srcLarge: srcLarge,
                srcMedium: srcMedium,
                srcSmall: srcSmall,
                srcPortrait: srcPortrait,
                srcLandscape: srcLandscape,
                srcTiny: srcTiny,
                page: page,
                position: position,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int width,
                required int height,
                required String url,
                required String photographer,
                required String photographerUrl,
                required int photographerId,
                required String avgColor,
                required String alt,
                required String srcOriginal,
                required String srcLarge2x,
                required String srcLarge,
                required String srcMedium,
                required String srcSmall,
                required String srcPortrait,
                required String srcLandscape,
                required String srcTiny,
                required int page,
                Value<int> position = const Value.absent(),
              }) => PhotosCompanion.insert(
                id: id,
                width: width,
                height: height,
                url: url,
                photographer: photographer,
                photographerUrl: photographerUrl,
                photographerId: photographerId,
                avgColor: avgColor,
                alt: alt,
                srcOriginal: srcOriginal,
                srcLarge2x: srcLarge2x,
                srcLarge: srcLarge,
                srcMedium: srcMedium,
                srcSmall: srcSmall,
                srcPortrait: srcPortrait,
                srcLandscape: srcLandscape,
                srcTiny: srcTiny,
                page: page,
                position: position,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PhotosTable,
      PhotoRow,
      $$PhotosTableFilterComposer,
      $$PhotosTableOrderingComposer,
      $$PhotosTableAnnotationComposer,
      $$PhotosTableCreateCompanionBuilder,
      $$PhotosTableUpdateCompanionBuilder,
      (PhotoRow, BaseReferences<_$AppDatabase, $PhotosTable, PhotoRow>),
      PhotoRow,
      PrefetchHooks Function()
    >;
typedef $$RemoteKeysTableCreateCompanionBuilder =
    RemoteKeysCompanion Function({
      Value<int> photoId,
      Value<int?> prevKey,
      Value<int?> nextKey,
    });
typedef $$RemoteKeysTableUpdateCompanionBuilder =
    RemoteKeysCompanion Function({
      Value<int> photoId,
      Value<int?> prevKey,
      Value<int?> nextKey,
    });

class $$RemoteKeysTableFilterComposer
    extends Composer<_$AppDatabase, $RemoteKeysTable> {
  $$RemoteKeysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get photoId => $composableBuilder(
    column: $table.photoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get prevKey => $composableBuilder(
    column: $table.prevKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextKey => $composableBuilder(
    column: $table.nextKey,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RemoteKeysTableOrderingComposer
    extends Composer<_$AppDatabase, $RemoteKeysTable> {
  $$RemoteKeysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get photoId => $composableBuilder(
    column: $table.photoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get prevKey => $composableBuilder(
    column: $table.prevKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextKey => $composableBuilder(
    column: $table.nextKey,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RemoteKeysTableAnnotationComposer
    extends Composer<_$AppDatabase, $RemoteKeysTable> {
  $$RemoteKeysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get photoId =>
      $composableBuilder(column: $table.photoId, builder: (column) => column);

  GeneratedColumn<int> get prevKey =>
      $composableBuilder(column: $table.prevKey, builder: (column) => column);

  GeneratedColumn<int> get nextKey =>
      $composableBuilder(column: $table.nextKey, builder: (column) => column);
}

class $$RemoteKeysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RemoteKeysTable,
          RemoteKeyRow,
          $$RemoteKeysTableFilterComposer,
          $$RemoteKeysTableOrderingComposer,
          $$RemoteKeysTableAnnotationComposer,
          $$RemoteKeysTableCreateCompanionBuilder,
          $$RemoteKeysTableUpdateCompanionBuilder,
          (
            RemoteKeyRow,
            BaseReferences<_$AppDatabase, $RemoteKeysTable, RemoteKeyRow>,
          ),
          RemoteKeyRow,
          PrefetchHooks Function()
        > {
  $$RemoteKeysTableTableManager(_$AppDatabase db, $RemoteKeysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RemoteKeysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RemoteKeysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RemoteKeysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> photoId = const Value.absent(),
                Value<int?> prevKey = const Value.absent(),
                Value<int?> nextKey = const Value.absent(),
              }) => RemoteKeysCompanion(
                photoId: photoId,
                prevKey: prevKey,
                nextKey: nextKey,
              ),
          createCompanionCallback:
              ({
                Value<int> photoId = const Value.absent(),
                Value<int?> prevKey = const Value.absent(),
                Value<int?> nextKey = const Value.absent(),
              }) => RemoteKeysCompanion.insert(
                photoId: photoId,
                prevKey: prevKey,
                nextKey: nextKey,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RemoteKeysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RemoteKeysTable,
      RemoteKeyRow,
      $$RemoteKeysTableFilterComposer,
      $$RemoteKeysTableOrderingComposer,
      $$RemoteKeysTableAnnotationComposer,
      $$RemoteKeysTableCreateCompanionBuilder,
      $$RemoteKeysTableUpdateCompanionBuilder,
      (
        RemoteKeyRow,
        BaseReferences<_$AppDatabase, $RemoteKeysTable, RemoteKeyRow>,
      ),
      RemoteKeyRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PhotosTableTableManager get photos =>
      $$PhotosTableTableManager(_db, _db.photos);
  $$RemoteKeysTableTableManager get remoteKeys =>
      $$RemoteKeysTableTableManager(_db, _db.remoteKeys);
}
