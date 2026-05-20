import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../core/utils/subscriptions_mixin.dart';
import '../../photos/data/photo_repository.dart';
import 'photo_detail_state.dart';

@injectable
class PhotoDetailCubit extends Cubit<PhotoDetailState>
    with SubscriptionsMixin {
  PhotoDetailCubit(this._repo) : super(const PhotoDetailState.loading());

  final PhotoRepository _repo;
  int? _currentId;
  int _generation = 0;

  Future<void> load(int id) async {
    _currentId = id;
    final gen = ++_generation;
    await cancelSubscriptions();
    addSubscription(
      _repo.watchPhotoById(id).listen((photo) {
        if (gen != _generation) return;
        if (photo != null) emit(PhotoDetailState.success(photo));
      }),
    );
    await _fetch(id, gen);
  }

  Future<void> retry() async {
    final id = _currentId;
    if (id == null) return;
    final gen = ++_generation;
    emit(const PhotoDetailState.loading());
    await _fetch(id, gen);
  }

  Future<void> _fetch(int id, int gen) async {
    final result = await _repo.fetchPhotoById(id);
    if (gen != _generation) return;
    result.fold(
      (photo) => emit(PhotoDetailState.success(photo)),
      (failure) {
        if (state is! PhotoDetailSuccess) {
          emit(PhotoDetailState.failure(failure.message));
        }
      },
    );
  }
}
