import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../photos/domain/entities/photo.dart';
import '../../domain/usecases/fetch_photo_usecase.dart';
import '../../domain/usecases/watch_photo_usecase.dart';
import 'photo_detail_event.dart';
import 'photo_detail_state.dart';

@injectable
class PhotoDetailBloc extends Bloc<PhotoDetailEvent, PhotoDetailState> {
  PhotoDetailBloc(this._fetch, this._watch)
    : super(const PhotoDetailState.loading()) {
    on<PhotoDetailRequested>(_onRequested, transformer: restartable());
    on<PhotoDetailRetried>(_onRetried, transformer: restartable());
    on<PhotoDetailCacheChanged>(_onCacheChanged);
  }

  final FetchPhotoUseCase _fetch;
  final WatchPhotoUseCase _watch;
  int? _currentId;
  StreamSubscription<Photo?>? _watchSubscription;

  Future<void> _onRequested(
    PhotoDetailRequested event,
    Emitter<PhotoDetailState> emit,
  ) async {
    _currentId = event.id;
    await _watchSubscription?.cancel();
    _watchSubscription = _watch(event.id).listen((photo) {
      add(PhotoDetailEvent.cacheChanged(photo));
    });
    await _load(event.id, emit);
  }

  Future<void> _onRetried(
    PhotoDetailRetried event,
    Emitter<PhotoDetailState> emit,
  ) async {
    final id = _currentId;
    if (id == null) return;
    emit(const PhotoDetailState.loading());
    await _load(id, emit);
  }

  void _onCacheChanged(
    PhotoDetailCacheChanged event,
    Emitter<PhotoDetailState> emit,
  ) {
    final photo = event.photo;
    if (photo != null) {
      emit(PhotoDetailState.success(photo));
    }
  }

  Future<void> _load(int id, Emitter<PhotoDetailState> emit) async {
    final result = await _fetch(id);
    result.fold(
      (photo) => emit(PhotoDetailState.success(photo)),
      (failure) {
        if (state is! PhotoDetailSuccess) {
          emit(PhotoDetailState.failure(failure.message));
        }
      },
    );
  }

  @override
  Future<void> close() async {
    await _watchSubscription?.cancel();
    return super.close();
  }
}
