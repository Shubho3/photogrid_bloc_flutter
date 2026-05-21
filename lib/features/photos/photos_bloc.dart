import 'package:flutter_bloc/flutter_bloc.dart';
 
import 'photo_repository.dart';
import 'photos_event.dart';
import 'photos_state.dart';
 
class PhotosBloc extends Bloc<PhotosEvent, PhotosState> {
  PhotosBloc(this._repo) : super(const PhotosState.initial()) {
    on<PhotosStarted>(_onStarted);
    on<PhotosRefreshRequested>(_onRefresh);
    on<PhotosRetryRequested>(_onRetry);
  }
 
  final PhotoRepository _repo;
 
  Future<void> _onStarted(
    PhotosStarted event,
    Emitter<PhotosState> emit,
  ) async {
    emit(const PhotosState.loading());
    await _loadPhotos(emit);
  }
 
  Future<void> _onRefresh(
    PhotosRefreshRequested event,
    Emitter<PhotosState> emit,
  ) async {
    emit(const PhotosState.loading());
    await _loadPhotos(emit);
  }
 
  Future<void> _onRetry(
    PhotosRetryRequested event,
    Emitter<PhotosState> emit,
  ) async {
    emit(const PhotosState.loading());
    await _loadPhotos(emit);
  }
 
  Future<void> _loadPhotos(Emitter<PhotosState> emit) async {
    final result = await _repo.fetchPhotos();
    result.fold(
      (photos) => emit(PhotosState.loaded(photos: photos)),
      (failure) => emit(PhotosState.failure(failure.message)),
    );
  }
}
