import 'dart:async';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class PhotoRow {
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

  factory PhotoRow.fromMap(Map<String, dynamic> map) {
    return PhotoRow(
      id: map['id'] as int,
      width: map['width'] as int,
      height: map['height'] as int,
      url: map['url'] as String,
      photographer: map['photographer'] as String,
      photographerUrl: map['photographer_url'] as String,
      photographerId: map['photographer_id'] as int,
      avgColor: map['avg_color'] as String,
      alt: map['alt'] as String,
      srcOriginal: map['src_original'] as String,
      srcLarge2x: map['src_large2x'] as String,
      srcLarge: map['src_large'] as String,
      srcMedium: map['src_medium'] as String,
      srcSmall: map['src_small'] as String,
      srcPortrait: map['src_portrait'] as String,
      srcLandscape: map['src_landscape'] as String,
      srcTiny: map['src_tiny'] as String,
      page: map['page'] as int,
      position: map['position'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'width': width,
      'height': height,
      'url': url,
      'photographer': photographer,
      'photographer_url': photographerUrl,
      'photographer_id': photographerId,
      'avg_color': avgColor,
      'alt': alt,
      'src_original': srcOriginal,
      'src_large2x': srcLarge2x,
      'src_large': srcLarge,
      'src_medium': srcMedium,
      'src_small': srcSmall,
      'src_portrait': srcPortrait,
      'src_landscape': srcLandscape,
      'src_tiny': srcTiny,
      'page': page,
      'position': position,
    };
  }
}

class RemoteKeyRow {
  final int photoId;
  final int? prevKey;
  final int? nextKey;

  const RemoteKeyRow({
    required this.photoId,
    this.prevKey,
    this.nextKey,
  });

  factory RemoteKeyRow.fromMap(Map<String, dynamic> map) {
    return RemoteKeyRow(
      photoId: map['photo_id'] as int,
      prevKey: map['prev_key'] as int?,
      nextKey: map['next_key'] as int?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'photo_id': photoId,
      'prev_key': prevKey,
      'next_key': nextKey,
    };
  }
}

class AppDatabase {
  AppDatabase({this.dbPath});
  final String? dbPath;

  Database? _database;
  final StreamController<void> _photosChangeController = StreamController<void>.broadcast();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = dbPath ?? await _getDbPath();
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE photos (
            id INTEGER PRIMARY KEY,
            width INTEGER NOT NULL,
            height INTEGER NOT NULL,
            url TEXT NOT NULL,
            photographer TEXT NOT NULL,
            photographer_url TEXT NOT NULL,
            photographer_id INTEGER NOT NULL,
            avg_color TEXT NOT NULL,
            alt TEXT NOT NULL,
            src_original TEXT NOT NULL,
            src_large2x TEXT NOT NULL,
            src_large TEXT NOT NULL,
            src_medium TEXT NOT NULL,
            src_small TEXT NOT NULL,
            src_portrait TEXT NOT NULL,
            src_landscape TEXT NOT NULL,
            src_tiny TEXT NOT NULL,
            page INTEGER NOT NULL,
            position INTEGER NOT NULL DEFAULT 0
          )
        ''');
        await db.execute('''
          CREATE TABLE remote_keys (
            photo_id INTEGER PRIMARY KEY,
            prev_key INTEGER,
            next_key INTEGER
          )
        ''');
      },
    );
  }

  Future<String> _getDbPath() async {
    final dir = await getApplicationDocumentsDirectory();
    return p.join(dir.path, 'launchertest.sqlite');
  }

  // Photos queries
  Stream<List<PhotoRow>> watchAllPhotos() {
    Future<List<PhotoRow>> fetch() async {
      final db = await database;
      final maps = await db.query(
        'photos',
        orderBy: 'page ASC, position ASC',
      );
      return maps.map((m) => PhotoRow.fromMap(m)).toList();
    }

    late StreamController<List<PhotoRow>> controller;
    StreamSubscription<void>? sub;

    controller = StreamController<List<PhotoRow>>(
      onListen: () async {
        try {
          controller.add(await fetch());
        } catch (e) {
          controller.addError(e);
        }
        sub = _photosChangeController.stream.listen((_) async {
          try {
            if (!controller.isClosed) {
              controller.add(await fetch());
            }
          } catch (e) {
            if (!controller.isClosed) {
              controller.addError(e);
            }
          }
        });
      },
      onCancel: () {
        sub?.cancel();
      },
    );
    return controller.stream;
  }

  Stream<PhotoRow?> watchPhotoById(int id) {
    Future<PhotoRow?> fetch() async {
      return getPhotoById(id);
    }

    late StreamController<PhotoRow?> controller;
    StreamSubscription<void>? sub;

    controller = StreamController<PhotoRow?>(
      onListen: () async {
        try {
          controller.add(await fetch());
        } catch (e) {
          controller.addError(e);
        }
        sub = _photosChangeController.stream.listen((_) async {
          try {
            if (!controller.isClosed) {
              controller.add(await fetch());
            }
          } catch (e) {
            if (!controller.isClosed) {
              controller.addError(e);
            }
          }
        });
      },
      onCancel: () {
        sub?.cancel();
      },
    );
    return controller.stream;
  }

  Future<PhotoRow?> getPhotoById(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'photos',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return PhotoRow.fromMap(maps.first);
  }

  Future<List<PhotoRow>> getPhotosForPage(int page) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'photos',
      where: 'page = ?',
      whereArgs: [page],
      orderBy: 'position ASC',
    );
    return maps.map((m) => PhotoRow.fromMap(m)).toList();
  }

  Future<void> insertPhotos(List<PhotoRow> rows) async {
    final db = await database;
    await db.transaction((txn) async {
      for (final row in rows) {
        await txn.insert(
          'photos',
          row.toMap(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
    _photosChangeController.add(null);
  }

  Future<void> upsertPhoto(PhotoRow row) async {
    final db = await database;
    await db.insert(
      'photos',
      row.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    _photosChangeController.add(null);
  }

  Future<void> clearPhotos() async {
    final db = await database;
    await db.delete('photos');
    _photosChangeController.add(null);
  }

  // RemoteKeys queries
  Future<RemoteKeyRow?> getRemoteKey(int photoId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'remote_keys',
      where: 'photo_id = ?',
      whereArgs: [photoId],
    );
    if (maps.isEmpty) return null;
    return RemoteKeyRow.fromMap(maps.first);
  }

  Future<void> insertRemoteKeys(List<RemoteKeyRow> rows) async {
    final db = await database;
    await db.transaction((txn) async {
      for (final row in rows) {
        await txn.insert(
          'remote_keys',
          row.toMap(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
  }

  Future<void> clearRemoteKeys() async {
    final db = await database;
    await db.delete('remote_keys');
  }

  Future<void> clearAll() async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.delete('photos');
      await txn.delete('remote_keys');
    });
    _photosChangeController.add(null);
  }
}
