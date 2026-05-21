import 'photo.dart';

sealed class PhotosEvent {
  const PhotosEvent();

  const factory PhotosEvent.started() = PhotosStarted;
  const factory PhotosEvent.nextPageRequested() = PhotosNextPageRequested;
  const factory PhotosEvent.refreshRequested() = PhotosRefreshRequested;
  const factory PhotosEvent.retryRequested() = PhotosRetryRequested;
  const factory PhotosEvent.cacheChanged(List<Photo> photos) = PhotosCacheChanged;
}

class PhotosStarted extends PhotosEvent {
  const PhotosStarted();
}

class PhotosNextPageRequested extends PhotosEvent {
  const PhotosNextPageRequested();
}

class PhotosRefreshRequested extends PhotosEvent {
  const PhotosRefreshRequested();
}

class PhotosRetryRequested extends PhotosEvent {
  const PhotosRetryRequested();
}

class PhotosCacheChanged extends PhotosEvent {
  final List<Photo> photos;
  const PhotosCacheChanged(this.photos);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PhotosCacheChanged &&
          runtimeType == other.runtimeType &&
          photos == other.photos;

  @override
  int get hashCode => photos.hashCode;
}
