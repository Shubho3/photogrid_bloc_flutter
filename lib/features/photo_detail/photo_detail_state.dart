import '../photos/photo.dart';

sealed class PhotoDetailState {
  const PhotoDetailState();

  const factory PhotoDetailState.loading() = PhotoDetailLoading;
  const factory PhotoDetailState.success(Photo photo) = PhotoDetailSuccess;
  const factory PhotoDetailState.failure(String message) = PhotoDetailFailure;
}

class PhotoDetailLoading extends PhotoDetailState {
  const PhotoDetailLoading();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PhotoDetailLoading && runtimeType == other.runtimeType;

  @override
  int get hashCode => runtimeType.hashCode;
}

class PhotoDetailSuccess extends PhotoDetailState {
  final Photo photo;
  const PhotoDetailSuccess(this.photo);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PhotoDetailSuccess &&
          runtimeType == other.runtimeType &&
          photo == other.photo;

  @override
  int get hashCode => photo.hashCode;
}

class PhotoDetailFailure extends PhotoDetailState {
  final String message;
  const PhotoDetailFailure(this.message);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PhotoDetailFailure &&
          runtimeType == other.runtimeType &&
          message == other.message;

  @override
  int get hashCode => message.hashCode;
}
