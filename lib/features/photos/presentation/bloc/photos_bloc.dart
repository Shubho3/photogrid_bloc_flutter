import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/api_constants.dart';
import '../../domain/entities/photo.dart';
import '../../domain/usecases/fetch_photo_page_usecase.dart';
import '../../domain/usecases/watch_cached_photos_usecase.dart';
import 'photos_event.dart';
import 'photos_state.dart';

@injectable
class PhotosBloc extends Bloc<PhotosEvent, PhotosState> {
  PhotosBloc(this._fetchPage, this._watchCached) : super(const PhotosState()) {
    on<PhotosStarted>(_onStarted);
    on<PhotosNextPageRequested>(_onNextPage, transformer: droppable());
    on<PhotosRefreshRequested>(_onRefresh, transformer: restartable());
    on<PhotosRetryRequested>(_onRetry);
    on<PhotosCacheChanged>(_onCacheChanged);
  }

  final FetchPhotoPageUseCase _fetchPage;
  final WatchCachedPhotosUseCase _watchCached;
  StreamSubscription<List<Photo>>? _cacheSubscription;

  Future<void> _onStarted(
    PhotosStarted event,
    Emitter<PhotosState> emit,
  ) async {
    await _cacheSubscription?.cancel();
    _cacheSubscription = _watchCached().listen((photos) {
      add(PhotosEvent.cacheChanged(photos));
    });
    emit(state.copyWith(status: PhotosStatus.loading, errorMessage: null));
    await _loadPage(
      page: ApiConstants.pagingInitialPage,
      clearCacheFirst: false,
      emit: emit,
    );
  }

  Future<void> _onNextPage(
    PhotosNextPageRequested event,
    Emitter<PhotosState> emit,
  ) async {
    if (!state.canLoadMore) return;
    emit(state.copyWith(status: PhotosStatus.loadingMore));
    await _loadPage(page: state.nextPage, clearCacheFirst: false, emit: emit);
  }

  Future<void> _onRefresh(
    PhotosRefreshRequested event,
    Emitter<PhotosState> emit,
  ) async {
    emit(state.copyWith(status: PhotosStatus.refreshing, errorMessage: null));
    await _loadPage(
      page: ApiConstants.pagingInitialPage,
      clearCacheFirst: true,
      emit: emit,
    );
  }

  Future<void> _onRetry(
    PhotosRetryRequested event,
    Emitter<PhotosState> emit,
  ) async {
    final isInitial = state.photos.isEmpty;
    emit(
      state.copyWith(
        status: isInitial ? PhotosStatus.loading : PhotosStatus.loadingMore,
        errorMessage: null,
      ),
    );
    await _loadPage(
      page: state.nextPage,
      clearCacheFirst: false,
      emit: emit,
    );
  }

  void _onCacheChanged(PhotosCacheChanged event, Emitter<PhotosState> emit) {
    emit(state.copyWith(photos: event.photos));
  }

  Future<void> _loadPage({
    required int page,
    required bool clearCacheFirst,
    required Emitter<PhotosState> emit,
  }) async {
    final result = await _fetchPage(
      page: page,
      clearCacheFirst: clearCacheFirst,
    );
    result.fold(
      (pageResult) {
        emit(
          state.copyWith(
            status: PhotosStatus.success,
            nextPage: page + 1,
            hasReachedEnd: pageResult.hasReachedEnd,
            errorMessage: null,
          ),
        );
      },
      (failure) {
        emit(
          state.copyWith(
            status: state.photos.isEmpty
                ? PhotosStatus.failure
                : PhotosStatus.failureAppend,
            errorMessage: failure.message,
          ),
        );
      },
    );
  }

  @override
  Future<void> close() async {
    await _cacheSubscription?.cancel();
    return super.close();
  }
}
