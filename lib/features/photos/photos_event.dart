sealed class PhotosEvent {
  const PhotosEvent();

  const factory PhotosEvent.started() = PhotosStarted;
  const factory PhotosEvent.refreshRequested() = PhotosRefreshRequested;
  const factory PhotosEvent.retryRequested() = PhotosRetryRequested;
}

class PhotosStarted extends PhotosEvent {
  const PhotosStarted();
}

class PhotosRefreshRequested extends PhotosEvent {
  const PhotosRefreshRequested();
}

class PhotosRetryRequested extends PhotosEvent {
  const PhotosRetryRequested();
}
