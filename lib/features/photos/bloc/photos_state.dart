import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/photo.dart';

part 'photos_state.freezed.dart';

@freezed
sealed class PhotosState with _$PhotosState {
  const factory PhotosState.initial() = PhotosInitial;
  const factory PhotosState.loading() = PhotosLoading;
  const factory PhotosState.loaded({
    required List<Photo> photos,
    required int nextPage,
    required bool hasReachedEnd,
    @Default(false) bool isLoadingMore,
    @Default(false) bool isRefreshing,
    String? appendError,
  }) = PhotosLoaded;
  const factory PhotosState.failure(String message) = PhotosFailure;

  const PhotosState._();

  bool get canLoadMore => switch (this) {
    PhotosLoaded(
      :final hasReachedEnd,
      :final isLoadingMore,
      :final isRefreshing,
    ) =>
      !hasReachedEnd && !isLoadingMore && !isRefreshing,
    _ => false,
  };
}
