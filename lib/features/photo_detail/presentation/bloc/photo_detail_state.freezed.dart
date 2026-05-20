// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'photo_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PhotoDetailState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoDetailState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhotoDetailState()';
}


}

/// @nodoc
class $PhotoDetailStateCopyWith<$Res>  {
$PhotoDetailStateCopyWith(PhotoDetailState _, $Res Function(PhotoDetailState) __);
}


/// Adds pattern-matching-related methods to [PhotoDetailState].
extension PhotoDetailStatePatterns on PhotoDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PhotoDetailLoading value)?  loading,TResult Function( PhotoDetailSuccess value)?  success,TResult Function( PhotoDetailFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PhotoDetailLoading() when loading != null:
return loading(_that);case PhotoDetailSuccess() when success != null:
return success(_that);case PhotoDetailFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PhotoDetailLoading value)  loading,required TResult Function( PhotoDetailSuccess value)  success,required TResult Function( PhotoDetailFailure value)  failure,}){
final _that = this;
switch (_that) {
case PhotoDetailLoading():
return loading(_that);case PhotoDetailSuccess():
return success(_that);case PhotoDetailFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PhotoDetailLoading value)?  loading,TResult? Function( PhotoDetailSuccess value)?  success,TResult? Function( PhotoDetailFailure value)?  failure,}){
final _that = this;
switch (_that) {
case PhotoDetailLoading() when loading != null:
return loading(_that);case PhotoDetailSuccess() when success != null:
return success(_that);case PhotoDetailFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Photo photo)?  success,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PhotoDetailLoading() when loading != null:
return loading();case PhotoDetailSuccess() when success != null:
return success(_that.photo);case PhotoDetailFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Photo photo)  success,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case PhotoDetailLoading():
return loading();case PhotoDetailSuccess():
return success(_that.photo);case PhotoDetailFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Photo photo)?  success,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case PhotoDetailLoading() when loading != null:
return loading();case PhotoDetailSuccess() when success != null:
return success(_that.photo);case PhotoDetailFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class PhotoDetailLoading implements PhotoDetailState {
  const PhotoDetailLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoDetailLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhotoDetailState.loading()';
}


}




/// @nodoc


class PhotoDetailSuccess implements PhotoDetailState {
  const PhotoDetailSuccess(this.photo);
  

 final  Photo photo;

/// Create a copy of PhotoDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoDetailSuccessCopyWith<PhotoDetailSuccess> get copyWith => _$PhotoDetailSuccessCopyWithImpl<PhotoDetailSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoDetailSuccess&&(identical(other.photo, photo) || other.photo == photo));
}


@override
int get hashCode => Object.hash(runtimeType,photo);

@override
String toString() {
  return 'PhotoDetailState.success(photo: $photo)';
}


}

/// @nodoc
abstract mixin class $PhotoDetailSuccessCopyWith<$Res> implements $PhotoDetailStateCopyWith<$Res> {
  factory $PhotoDetailSuccessCopyWith(PhotoDetailSuccess value, $Res Function(PhotoDetailSuccess) _then) = _$PhotoDetailSuccessCopyWithImpl;
@useResult
$Res call({
 Photo photo
});


$PhotoCopyWith<$Res> get photo;

}
/// @nodoc
class _$PhotoDetailSuccessCopyWithImpl<$Res>
    implements $PhotoDetailSuccessCopyWith<$Res> {
  _$PhotoDetailSuccessCopyWithImpl(this._self, this._then);

  final PhotoDetailSuccess _self;
  final $Res Function(PhotoDetailSuccess) _then;

/// Create a copy of PhotoDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? photo = null,}) {
  return _then(PhotoDetailSuccess(
null == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as Photo,
  ));
}

/// Create a copy of PhotoDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoCopyWith<$Res> get photo {
  
  return $PhotoCopyWith<$Res>(_self.photo, (value) {
    return _then(_self.copyWith(photo: value));
  });
}
}

/// @nodoc


class PhotoDetailFailure implements PhotoDetailState {
  const PhotoDetailFailure(this.message);
  

 final  String message;

/// Create a copy of PhotoDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoDetailFailureCopyWith<PhotoDetailFailure> get copyWith => _$PhotoDetailFailureCopyWithImpl<PhotoDetailFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoDetailFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'PhotoDetailState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $PhotoDetailFailureCopyWith<$Res> implements $PhotoDetailStateCopyWith<$Res> {
  factory $PhotoDetailFailureCopyWith(PhotoDetailFailure value, $Res Function(PhotoDetailFailure) _then) = _$PhotoDetailFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$PhotoDetailFailureCopyWithImpl<$Res>
    implements $PhotoDetailFailureCopyWith<$Res> {
  _$PhotoDetailFailureCopyWithImpl(this._self, this._then);

  final PhotoDetailFailure _self;
  final $Res Function(PhotoDetailFailure) _then;

/// Create a copy of PhotoDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(PhotoDetailFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
