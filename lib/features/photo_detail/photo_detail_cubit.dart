import 'package:flutter_bloc/flutter_bloc.dart';

import '../photos/photo_repository.dart';
import 'photo_detail_state.dart';

class PhotoDetailCubit extends Cubit<PhotoDetailState> {
  PhotoDetailCubit(this._repo) : super(const PhotoDetailState.loading());

  final PhotoRepository _repo;
  int? _currentId;

  Future<void> load(int id) async {
    _currentId = id;
    emit(const PhotoDetailState.loading());
    await _fetch(id);
  }

  Future<void> retry() async {
    final id = _currentId;
    if (id == null) return;
    emit(const PhotoDetailState.loading());
    await _fetch(id);
  }

  Future<void> _fetch(int id) async {
    final result = await _repo.fetchPhotoById(id);
    result.fold(
      (photo) => emit(PhotoDetailState.success(photo)),
      (failure) => emit(PhotoDetailState.failure(failure.message)),
    );
  }
}
