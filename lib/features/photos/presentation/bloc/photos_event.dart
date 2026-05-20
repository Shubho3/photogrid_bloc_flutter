import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/photo.dart';

part 'photos_event.freezed.dart';

@freezed
sealed class PhotosEvent with _$PhotosEvent {
  const factory PhotosEvent.started() = PhotosStarted;
  const factory PhotosEvent.nextPageRequested() = PhotosNextPageRequested;
  const factory PhotosEvent.refreshRequested() = PhotosRefreshRequested;
  const factory PhotosEvent.retryRequested() = PhotosRetryRequested;
  const factory PhotosEvent.cacheChanged(List<Photo> photos) = PhotosCacheChanged;
}
