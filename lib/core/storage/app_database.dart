import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/photos_table.dart';
import 'tables/remote_keys_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Photos, RemoteKeys])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  // Photos queries
  Stream<List<PhotoRow>> watchAllPhotos() {
    return (select(photos)
          ..orderBy([
            (t) => OrderingTerm.asc(t.page),
            (t) => OrderingTerm.asc(t.position),
          ]))
        .watch();
  }

  Stream<PhotoRow?> watchPhotoById(int id) {
    return (select(photos)..where((t) => t.id.equals(id))).watchSingleOrNull();
  }

  Future<PhotoRow?> getPhotoById(int id) {
    return (select(photos)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<List<PhotoRow>> getPhotosForPage(int page) {
    return (select(photos)
          ..where((t) => t.page.equals(page))
          ..orderBy([(t) => OrderingTerm.asc(t.position)]))
        .get();
  }

  Future<void> insertPhotos(List<PhotosCompanion> rows) async {
    await batch((b) {
      b.insertAll(photos, rows, mode: InsertMode.insertOrReplace);
    });
  }

  Future<void> upsertPhoto(PhotosCompanion row) =>
      into(photos).insertOnConflictUpdate(row);

  Future<void> clearPhotos() => delete(photos).go();

  // RemoteKeys queries
  Future<RemoteKeyRow?> getRemoteKey(int photoId) {
    return (select(remoteKeys)..where((t) => t.photoId.equals(photoId)))
        .getSingleOrNull();
  }

  Future<void> insertRemoteKeys(List<RemoteKeysCompanion> rows) async {
    await batch((b) {
      b.insertAll(remoteKeys, rows, mode: InsertMode.insertOrReplace);
    });
  }

  Future<void> clearRemoteKeys() => delete(remoteKeys).go();

  Future<void> clearAll() async {
    await transaction(() async {
      await clearPhotos();
      await clearRemoteKeys();
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'launchertest.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

@module
abstract class DatabaseModule {
  @lazySingleton
  AppDatabase get appDatabase => AppDatabase();
}
