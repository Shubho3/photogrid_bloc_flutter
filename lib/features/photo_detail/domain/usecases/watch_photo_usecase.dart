import 'package:injectable/injectable.dart';

import '../../../photos/domain/entities/photo.dart';
import '../../../photos/domain/repositories/photo_repository.dart';

@injectable
class WatchPhotoUseCase {
  WatchPhotoUseCase(this._repository);
  final PhotoRepository _repository;

  Stream<Photo?> call(int id) => _repository.watchPhotoById(id);
}
