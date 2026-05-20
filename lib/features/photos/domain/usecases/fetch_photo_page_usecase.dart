import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../repositories/photo_repository.dart';

@injectable
class FetchPhotoPageUseCase {
  FetchPhotoPageUseCase(this._repository);
  final PhotoRepository _repository;

  Future<Result<PageResult, Failure>> call({
    required int page,
    bool clearCacheFirst = false,
  }) => _repository.fetchPage(page: page, clearCacheFirst: clearCacheFirst);
}
