// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'photos_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PhotosState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotosState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhotosState()';
}


}

/// @nodoc
class $PhotosStateCopyWith<$Res>  {
$PhotosStateCopyWith(PhotosState _, $Res Function(PhotosState) __);
}


/// Adds pattern-matching-related methods to [PhotosState].
extension PhotosStatePatterns on PhotosState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PhotosInitial value)?  initial,TResult Function( PhotosLoading value)?  loading,TResult Function( PhotosLoaded value)?  loaded,TResult Function( PhotosFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PhotosInitial() when initial != null:
return initial(_that);case PhotosLoading() when loading != null:
return loading(_that);case PhotosLoaded() when loaded != null:
return loaded(_that);case PhotosFailure() when failure != null:
return failure(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PhotosInitial value)  initial,required TResult Function( PhotosLoading value)  loading,required TResult Function( PhotosLoaded value)  loaded,required TResult Function( PhotosFailure value)  failure,}){
final _that = this;
switch (_that) {
case PhotosInitial():
return initial(_that);case PhotosLoading():
return loading(_that);case PhotosLoaded():
return loaded(_that);case PhotosFailure():
return failure(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PhotosInitial value)?  initial,TResult? Function( PhotosLoading value)?  loading,TResult? Function( PhotosLoaded value)?  loaded,TResult? Function( PhotosFailure value)?  failure,}){
final _that = this;
switch (_that) {
case PhotosInitial() when initial != null:
return initial(_that);case PhotosLoading() when loading != null:
return loading(_that);case PhotosLoaded() when loaded != null:
return loaded(_that);case PhotosFailure() when failure != null:
return failure(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<Photo> photos,  int nextPage,  bool hasReachedEnd,  bool isLoadingMore,  bool isRefreshing,  String? appendError)?  loaded,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PhotosInitial() when initial != null:
return initial();case PhotosLoading() when loading != null:
return loading();case PhotosLoaded() when loaded != null:
return loaded(_that.photos,_that.nextPage,_that.hasReachedEnd,_that.isLoadingMore,_that.isRefreshing,_that.appendError);case PhotosFailure() when failure != null:
return failure(_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<Photo> photos,  int nextPage,  bool hasReachedEnd,  bool isLoadingMore,  bool isRefreshing,  String? appendError)  loaded,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case PhotosInitial():
return initial();case PhotosLoading():
return loading();case PhotosLoaded():
return loaded(_that.photos,_that.nextPage,_that.hasReachedEnd,_that.isLoadingMore,_that.isRefreshing,_that.appendError);case PhotosFailure():
return failure(_that.message);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<Photo> photos,  int nextPage,  bool hasReachedEnd,  bool isLoadingMore,  bool isRefreshing,  String? appendError)?  loaded,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case PhotosInitial() when initial != null:
return initial();case PhotosLoading() when loading != null:
return loading();case PhotosLoaded() when loaded != null:
return loaded(_that.photos,_that.nextPage,_that.hasReachedEnd,_that.isLoadingMore,_that.isRefreshing,_that.appendError);case PhotosFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class PhotosInitial extends PhotosState {
  const PhotosInitial(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotosInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhotosState.initial()';
}


}




/// @nodoc


class PhotosLoading extends PhotosState {
  const PhotosLoading(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotosLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhotosState.loading()';
}


}




/// @nodoc


class PhotosLoaded extends PhotosState {
  const PhotosLoaded({required final  List<Photo> photos, required this.nextPage, required this.hasReachedEnd, this.isLoadingMore = false, this.isRefreshing = false, this.appendError}): _photos = photos,super._();
  

 final  List<Photo> _photos;
 List<Photo> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

 final  int nextPage;
 final  bool hasReachedEnd;
@JsonKey() final  bool isLoadingMore;
@JsonKey() final  bool isRefreshing;
 final  String? appendError;

/// Create a copy of PhotosState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotosLoadedCopyWith<PhotosLoaded> get copyWith => _$PhotosLoadedCopyWithImpl<PhotosLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotosLoaded&&const DeepCollectionEquality().equals(other._photos, _photos)&&(identical(other.nextPage, nextPage) || other.nextPage == nextPage)&&(identical(other.hasReachedEnd, hasReachedEnd) || other.hasReachedEnd == hasReachedEnd)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.appendError, appendError) || other.appendError == appendError));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_photos),nextPage,hasReachedEnd,isLoadingMore,isRefreshing,appendError);

@override
String toString() {
  return 'PhotosState.loaded(photos: $photos, nextPage: $nextPage, hasReachedEnd: $hasReachedEnd, isLoadingMore: $isLoadingMore, isRefreshing: $isRefreshing, appendError: $appendError)';
}


}

/// @nodoc
abstract mixin class $PhotosLoadedCopyWith<$Res> implements $PhotosStateCopyWith<$Res> {
  factory $PhotosLoadedCopyWith(PhotosLoaded value, $Res Function(PhotosLoaded) _then) = _$PhotosLoadedCopyWithImpl;
@useResult
$Res call({
 List<Photo> photos, int nextPage, bool hasReachedEnd, bool isLoadingMore, bool isRefreshing, String? appendError
});




}
/// @nodoc
class _$PhotosLoadedCopyWithImpl<$Res>
    implements $PhotosLoadedCopyWith<$Res> {
  _$PhotosLoadedCopyWithImpl(this._self, this._then);

  final PhotosLoaded _self;
  final $Res Function(PhotosLoaded) _then;

/// Create a copy of PhotosState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? photos = null,Object? nextPage = null,Object? hasReachedEnd = null,Object? isLoadingMore = null,Object? isRefreshing = null,Object? appendError = freezed,}) {
  return _then(PhotosLoaded(
photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<Photo>,nextPage: null == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as int,hasReachedEnd: null == hasReachedEnd ? _self.hasReachedEnd : hasReachedEnd // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,appendError: freezed == appendError ? _self.appendError : appendError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class PhotosFailure extends PhotosState {
  const PhotosFailure(this.message): super._();
  

 final  String message;

/// Create a copy of PhotosState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotosFailureCopyWith<PhotosFailure> get copyWith => _$PhotosFailureCopyWithImpl<PhotosFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotosFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'PhotosState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $PhotosFailureCopyWith<$Res> implements $PhotosStateCopyWith<$Res> {
  factory $PhotosFailureCopyWith(PhotosFailure value, $Res Function(PhotosFailure) _then) = _$PhotosFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$PhotosFailureCopyWithImpl<$Res>
    implements $PhotosFailureCopyWith<$Res> {
  _$PhotosFailureCopyWithImpl(this._self, this._then);

  final PhotosFailure _self;
  final $Res Function(PhotosFailure) _then;

/// Create a copy of PhotosState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(PhotosFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
