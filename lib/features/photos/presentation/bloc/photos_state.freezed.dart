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

 PhotosStatus get status; List<Photo> get photos; int get nextPage; bool get hasReachedEnd; String? get errorMessage;
/// Create a copy of PhotosState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotosStateCopyWith<PhotosState> get copyWith => _$PhotosStateCopyWithImpl<PhotosState>(this as PhotosState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotosState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.photos, photos)&&(identical(other.nextPage, nextPage) || other.nextPage == nextPage)&&(identical(other.hasReachedEnd, hasReachedEnd) || other.hasReachedEnd == hasReachedEnd)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(photos),nextPage,hasReachedEnd,errorMessage);

@override
String toString() {
  return 'PhotosState(status: $status, photos: $photos, nextPage: $nextPage, hasReachedEnd: $hasReachedEnd, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $PhotosStateCopyWith<$Res>  {
  factory $PhotosStateCopyWith(PhotosState value, $Res Function(PhotosState) _then) = _$PhotosStateCopyWithImpl;
@useResult
$Res call({
 PhotosStatus status, List<Photo> photos, int nextPage, bool hasReachedEnd, String? errorMessage
});




}
/// @nodoc
class _$PhotosStateCopyWithImpl<$Res>
    implements $PhotosStateCopyWith<$Res> {
  _$PhotosStateCopyWithImpl(this._self, this._then);

  final PhotosState _self;
  final $Res Function(PhotosState) _then;

/// Create a copy of PhotosState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? photos = null,Object? nextPage = null,Object? hasReachedEnd = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PhotosStatus,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<Photo>,nextPage: null == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as int,hasReachedEnd: null == hasReachedEnd ? _self.hasReachedEnd : hasReachedEnd // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhotosState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhotosState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhotosState value)  $default,){
final _that = this;
switch (_that) {
case _PhotosState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhotosState value)?  $default,){
final _that = this;
switch (_that) {
case _PhotosState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PhotosStatus status,  List<Photo> photos,  int nextPage,  bool hasReachedEnd,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhotosState() when $default != null:
return $default(_that.status,_that.photos,_that.nextPage,_that.hasReachedEnd,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PhotosStatus status,  List<Photo> photos,  int nextPage,  bool hasReachedEnd,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _PhotosState():
return $default(_that.status,_that.photos,_that.nextPage,_that.hasReachedEnd,_that.errorMessage);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PhotosStatus status,  List<Photo> photos,  int nextPage,  bool hasReachedEnd,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _PhotosState() when $default != null:
return $default(_that.status,_that.photos,_that.nextPage,_that.hasReachedEnd,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _PhotosState extends PhotosState {
  const _PhotosState({this.status = PhotosStatus.initial, final  List<Photo> photos = const <Photo>[], this.nextPage = 1, this.hasReachedEnd = false, this.errorMessage}): _photos = photos,super._();
  

@override@JsonKey() final  PhotosStatus status;
 final  List<Photo> _photos;
@override@JsonKey() List<Photo> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

@override@JsonKey() final  int nextPage;
@override@JsonKey() final  bool hasReachedEnd;
@override final  String? errorMessage;

/// Create a copy of PhotosState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhotosStateCopyWith<_PhotosState> get copyWith => __$PhotosStateCopyWithImpl<_PhotosState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhotosState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._photos, _photos)&&(identical(other.nextPage, nextPage) || other.nextPage == nextPage)&&(identical(other.hasReachedEnd, hasReachedEnd) || other.hasReachedEnd == hasReachedEnd)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_photos),nextPage,hasReachedEnd,errorMessage);

@override
String toString() {
  return 'PhotosState(status: $status, photos: $photos, nextPage: $nextPage, hasReachedEnd: $hasReachedEnd, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$PhotosStateCopyWith<$Res> implements $PhotosStateCopyWith<$Res> {
  factory _$PhotosStateCopyWith(_PhotosState value, $Res Function(_PhotosState) _then) = __$PhotosStateCopyWithImpl;
@override @useResult
$Res call({
 PhotosStatus status, List<Photo> photos, int nextPage, bool hasReachedEnd, String? errorMessage
});




}
/// @nodoc
class __$PhotosStateCopyWithImpl<$Res>
    implements _$PhotosStateCopyWith<$Res> {
  __$PhotosStateCopyWithImpl(this._self, this._then);

  final _PhotosState _self;
  final $Res Function(_PhotosState) _then;

/// Create a copy of PhotosState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? photos = null,Object? nextPage = null,Object? hasReachedEnd = null,Object? errorMessage = freezed,}) {
  return _then(_PhotosState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PhotosStatus,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<Photo>,nextPage: null == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as int,hasReachedEnd: null == hasReachedEnd ? _self.hasReachedEnd : hasReachedEnd // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
