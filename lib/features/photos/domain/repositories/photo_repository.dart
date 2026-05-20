import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../entities/photo.dart';

class PageResult {
  const PageResult({required this.photos, required this.hasReachedEnd});
  final List<Photo> photos;
  final bool hasReachedEnd;
}

abstract class PhotoRepository {
  Stream<List<Photo>> watchCachedPhotos();
  Stream<Photo?> watchPhotoById(int id);

  Future<Result<PageResult, Failure>> fetchPage({
    required int page,
    bool clearCacheFirst = false,
  });

  Future<Result<Photo, Failure>> fetchPhotoById(int id);

  Future<void> clearCache();
}
