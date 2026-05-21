import '../../core/storage/app_database.dart';

abstract class PhotosLocalDataSource {
  Stream<List<PhotoRow>> watchAllPhotos();
  Stream<PhotoRow?> watchPhotoById(int id);
  Future<PhotoRow?> getPhotoById(int id);
  Future<void> insertPhotos(List<PhotoRow> rows);
  Future<void> upsertPhoto(PhotoRow row);
  Future<void> clearAll();
}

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
  Future<void> insertPhotos(List<PhotoRow> rows) =>
      _db.insertPhotos(rows);

  @override
  Future<void> upsertPhoto(PhotoRow row) => _db.upsertPhoto(row);

  @override
  Future<void> clearAll() => _db.clearAll();
}
