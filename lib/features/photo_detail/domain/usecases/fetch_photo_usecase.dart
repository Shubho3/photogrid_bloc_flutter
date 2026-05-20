import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../../photos/domain/entities/photo.dart';
import '../../../photos/domain/repositories/photo_repository.dart';

@injectable
class FetchPhotoUseCase {
  FetchPhotoUseCase(this._repository);
  final PhotoRepository _repository;

  Future<Result<Photo, Failure>> call(int id) =>
      _repository.fetchPhotoById(id);
}
