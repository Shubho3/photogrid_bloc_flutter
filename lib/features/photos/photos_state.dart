import 'photo.dart';

sealed class PhotosState {
  const PhotosState();

  const factory PhotosState.initial() = PhotosInitial;
  const factory PhotosState.loading() = PhotosLoading;
  const factory PhotosState.loaded({
    required List<Photo> photos,
    required int nextPage,
    required bool hasReachedEnd,
    bool isLoadingMore,
    bool isRefreshing,
    String? appendError,
  }) = PhotosLoaded;
  const factory PhotosState.failure(String message) = PhotosFailure;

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

class PhotosInitial extends PhotosState {
  const PhotosInitial();
}

class PhotosLoading extends PhotosState {
  const PhotosLoading();
}

class PhotosLoaded extends PhotosState {
  final List<Photo> photos;
  final int nextPage;
  final bool hasReachedEnd;
  final bool isLoadingMore;
  final bool isRefreshing;
  final String? appendError;

  const PhotosLoaded({
    required this.photos,
    required this.nextPage,
    required this.hasReachedEnd,
    this.isLoadingMore = false,
    this.isRefreshing = false,
    this.appendError,
  });

  PhotosLoaded copyWith({
    List<Photo>? photos,
    int? nextPage,
    bool? hasReachedEnd,
    bool? isLoadingMore,
    bool? isRefreshing,
    String? appendError,
  }) {
    return PhotosLoaded(
      photos: photos ?? this.photos,
      nextPage: nextPage ?? this.nextPage,
      hasReachedEnd: hasReachedEnd ?? this.hasReachedEnd,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      appendError: appendError ?? this.appendError,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PhotosLoaded &&
          runtimeType == other.runtimeType &&
          photos == other.photos &&
          nextPage == other.nextPage &&
          hasReachedEnd == other.hasReachedEnd &&
          isLoadingMore == other.isLoadingMore &&
          isRefreshing == other.isRefreshing &&
          appendError == other.appendError;

  @override
  int get hashCode =>
      photos.hashCode ^
      nextPage.hashCode ^
      hasReachedEnd.hashCode ^
      isLoadingMore.hashCode ^
      isRefreshing.hashCode ^
      appendError.hashCode;
}

class PhotosFailure extends PhotosState {
  final String message;
  const PhotosFailure(this.message);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PhotosFailure &&
          runtimeType == other.runtimeType &&
          message == other.message;

  @override
  int get hashCode => message.hashCode;
}
