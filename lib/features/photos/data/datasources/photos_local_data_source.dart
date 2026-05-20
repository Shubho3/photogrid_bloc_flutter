import 'package:injectable/injectable.dart';

import '../../../../core/storage/app_database.dart';

abstract class PhotosLocalDataSource {
  Stream<List<PhotoRow>> watchAllPhotos();
  Stream<PhotoRow?> watchPhotoById(int id);
  Future<PhotoRow?> getPhotoById(int id);
  Future<void> insertPhotos(List<PhotosCompanion> rows);
  Future<void> upsertPhoto(PhotosCompanion row);
  Future<void> clearAll();
}

@LazySingleton(as: PhotosLocalDataSource)
class PhotosLocalDataSourceImpl implements PhotosLocalDataSource {
  PhotosLocalDataSourceImpl(this._db);
  final AppDatabase _db;

  @override
  Stream<List<PhotoRow>> watchAllPhotos() => _db.watchAllPhotos();

  @override
  Stream<PhotoRow?> watchPhotoById(int id) => _db.watchPhotoById(id);

  @override
  Future<PhotoRow?> getPhotoById(int id) => _db.getPhotoById(id);

  @override
  Future<void> insertPhotos(List<PhotosCompanion> rows) =>
      _db.insertPhotos(rows);

  @override
  Future<void> upsertPhoto(PhotosCompanion row) => _db.upsertPhoto(row);

  @override
  Future<void> clearAll() => _db.clearAll();
}
