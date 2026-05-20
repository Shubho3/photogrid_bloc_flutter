import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/photo.dart';

part 'photos_state.freezed.dart';

enum PhotosStatus {
  initial,
  loading,
  loadingMore,
  refreshing,
  success,
  failure,
  failureAppend,
}

@freezed
abstract class PhotosState with _$PhotosState {
  const factory PhotosState({
    @Default(PhotosStatus.initial) PhotosStatus status,
    @Default(<Photo>[]) List<Photo> photos,
    @Default(1) int nextPage,
    @Default(false) bool hasReachedEnd,
    String? errorMessage,
  }) = _PhotosState;

  const PhotosState._();

  bool get isInitialLoading =>
      status == PhotosStatus.loading && photos.isEmpty;
  bool get isInitialFailure =>
      status == PhotosStatus.failure && photos.isEmpty;
  bool get isEmpty =>
      status == PhotosStatus.success && photos.isEmpty;
  bool get canLoadMore =>
      !hasReachedEnd &&
      status != PhotosStatus.loadingMore &&
      status != PhotosStatus.loading &&
      status != PhotosStatus.refreshing;
}
