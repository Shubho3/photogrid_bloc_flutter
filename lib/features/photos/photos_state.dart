import 'photo.dart';

sealed class PhotosState {
  const PhotosState();

  const factory PhotosState.initial() = PhotosInitial;
  const factory PhotosState.loading() = PhotosLoading;
  const factory PhotosState.loaded({required List<Photo> photos}) = PhotosLoaded;
  const factory PhotosState.failure(String message) = PhotosFailure;
}

class PhotosInitial extends PhotosState {
  const PhotosInitial();
}

class PhotosLoading extends PhotosState {
  const PhotosLoading();
}

class PhotosLoaded extends PhotosState {
  final List<Photo> photos;

  const PhotosLoaded({required this.photos});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PhotosLoaded &&
          runtimeType == other.runtimeType &&
          photos == other.photos;

  @override
  int get hashCode => photos.hashCode;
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
