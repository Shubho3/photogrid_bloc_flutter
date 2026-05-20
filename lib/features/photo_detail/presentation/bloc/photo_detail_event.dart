import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../photos/domain/entities/photo.dart';

part 'photo_detail_event.freezed.dart';

@freezed
sealed class PhotoDetailEvent with _$PhotoDetailEvent {
  const factory PhotoDetailEvent.requested(int id) = PhotoDetailRequested;
  const factory PhotoDetailEvent.retried() = PhotoDetailRetried;
  const factory PhotoDetailEvent.cacheChanged(Photo? photo) =
      PhotoDetailCacheChanged;
}
