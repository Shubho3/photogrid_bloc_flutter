import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../photos/domain/entities/photo.dart';

part 'photo_detail_state.freezed.dart';

@freezed
sealed class PhotoDetailState with _$PhotoDetailState {
  const factory PhotoDetailState.loading() = PhotoDetailLoading;
  const factory PhotoDetailState.success(Photo photo) = PhotoDetailSuccess;
  const factory PhotoDetailState.failure(String message) = PhotoDetailFailure;
}
