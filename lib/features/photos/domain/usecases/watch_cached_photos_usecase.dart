import 'package:injectable/injectable.dart';

import '../entities/photo.dart';
import '../repositories/photo_repository.dart';

@injectable
class WatchCachedPhotosUseCase {
  WatchCachedPhotosUseCase(this._repository);
  final PhotoRepository _repository;

  Stream<List<Photo>> call() => _repository.watchCachedPhotos();
}
