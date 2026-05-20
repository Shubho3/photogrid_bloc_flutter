import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/utils/subscriptions_mixin.dart';
import '../data/photo_repository.dart';
import 'photos_event.dart';
import 'photos_state.dart';

@injectable
class PhotosBloc extends Bloc<PhotosEvent, PhotosState>
    with SubscriptionsMixin {
  PhotosBloc(this._repo) : super(const PhotosState.initial()) {
    on<PhotosStarted>(_onStarted);
    on<PhotosNextPageRequested>(_onNextPage, transformer: droppable());
    on<PhotosRefreshRequested>(_onRefresh, transformer: restartable());
    on<PhotosRetryRequested>(_onRetry);
    on<PhotosCacheChanged>(_onCacheChanged);
  }

  final PhotoRepository _repo;

  Future<void> _onStarted(
    PhotosStarted event,
    Emitter<PhotosState> emit,
  ) async {
    await cancelSubscriptions();
    addSubscription(
      _repo.watchCachedPhotos().listen((photos) {
        add(PhotosEvent.cacheChanged(photos));
      }),
    );
    emit(const PhotosState.loading());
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
    final s = state;
    if (s is! PhotosLoaded || !s.canLoadMore) return;
    emit(s.copyWith(isLoadingMore: true, appendError: null));
    await _loadPage(page: s.nextPage, clearCacheFirst: false, emit: emit);
  }

  Future<void> _onRefresh(
    PhotosRefreshRequested event,
    Emitter<PhotosState> emit,
  ) async {
    final s = state;
    if (s is PhotosLoaded) {
      emit(s.copyWith(isRefreshing: true, appendError: null));
    } else {
      emit(const PhotosState.loading());
    }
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
    final s = state;
    if (s is PhotosFailure || s is PhotosInitial) {
      emit(const PhotosState.loading());
      await _loadPage(
        page: ApiConstants.pagingInitialPage,
        clearCacheFirst: false,
        emit: emit,
      );
    } else if (s is PhotosLoaded) {
      emit(s.copyWith(isLoadingMore: true, appendError: null));
      await _loadPage(
        page: s.nextPage,
        clearCacheFirst: false,
        emit: emit,
      );
    }
  }

  void _onCacheChanged(
    PhotosCacheChanged event,
    Emitter<PhotosState> emit,
  ) {
    final s = state;
    if (s is PhotosLoaded) {
      emit(s.copyWith(photos: event.photos));
    }
  }

  Future<void> _loadPage({
    required int page,
    required bool clearCacheFirst,
    required Emitter<PhotosState> emit,
  }) async {
    final result = await _repo.fetchPage(
      page: page,
      clearCacheFirst: clearCacheFirst,
    );
    result.fold(
      (pageResult) {
        final s = state;
        final existing = s is PhotosLoaded ? s.photos : pageResult.photos;
        emit(
          PhotosState.loaded(
            photos: existing,
            nextPage: page + 1,
            hasReachedEnd: pageResult.hasReachedEnd,
            isLoadingMore: false,
            isRefreshing: false,
            appendError: null,
          ),
        );
      },
      (failure) {
        final s = state;
        if (s is PhotosLoaded) {
          emit(
            s.copyWith(
              isLoadingMore: false,
              isRefreshing: false,
              appendError: failure.message,
            ),
          );
        } else {
          emit(PhotosState.failure(failure.message));
        }
      },
    );
  }
}
