// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'photo_detail_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PhotoDetailEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoDetailEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhotoDetailEvent()';
}


}

/// @nodoc
class $PhotoDetailEventCopyWith<$Res>  {
$PhotoDetailEventCopyWith(PhotoDetailEvent _, $Res Function(PhotoDetailEvent) __);
}


/// Adds pattern-matching-related methods to [PhotoDetailEvent].
extension PhotoDetailEventPatterns on PhotoDetailEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PhotoDetailRequested value)?  requested,TResult Function( PhotoDetailRetried value)?  retried,TResult Function( PhotoDetailCacheChanged value)?  cacheChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PhotoDetailRequested() when requested != null:
return requested(_that);case PhotoDetailRetried() when retried != null:
return retried(_that);case PhotoDetailCacheChanged() when cacheChanged != null:
return cacheChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PhotoDetailRequested value)  requested,required TResult Function( PhotoDetailRetried value)  retried,required TResult Function( PhotoDetailCacheChanged value)  cacheChanged,}){
final _that = this;
switch (_that) {
case PhotoDetailRequested():
return requested(_that);case PhotoDetailRetried():
return retried(_that);case PhotoDetailCacheChanged():
return cacheChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PhotoDetailRequested value)?  requested,TResult? Function( PhotoDetailRetried value)?  retried,TResult? Function( PhotoDetailCacheChanged value)?  cacheChanged,}){
final _that = this;
switch (_that) {
case PhotoDetailRequested() when requested != null:
return requested(_that);case PhotoDetailRetried() when retried != null:
return retried(_that);case PhotoDetailCacheChanged() when cacheChanged != null:
return cacheChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int id)?  requested,TResult Function()?  retried,TResult Function( Photo? photo)?  cacheChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PhotoDetailRequested() when requested != null:
return requested(_that.id);case PhotoDetailRetried() when retried != null:
return retried();case PhotoDetailCacheChanged() when cacheChanged != null:
return cacheChanged(_that.photo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int id)  requested,required TResult Function()  retried,required TResult Function( Photo? photo)  cacheChanged,}) {final _that = this;
switch (_that) {
case PhotoDetailRequested():
return requested(_that.id);case PhotoDetailRetried():
return retried();case PhotoDetailCacheChanged():
return cacheChanged(_that.photo);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int id)?  requested,TResult? Function()?  retried,TResult? Function( Photo? photo)?  cacheChanged,}) {final _that = this;
switch (_that) {
case PhotoDetailRequested() when requested != null:
return requested(_that.id);case PhotoDetailRetried() when retried != null:
return retried();case PhotoDetailCacheChanged() when cacheChanged != null:
return cacheChanged(_that.photo);case _:
  return null;

}
}

}

/// @nodoc


class PhotoDetailRequested implements PhotoDetailEvent {
  const PhotoDetailRequested(this.id);
  

 final  int id;

/// Create a copy of PhotoDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoDetailRequestedCopyWith<PhotoDetailRequested> get copyWith => _$PhotoDetailRequestedCopyWithImpl<PhotoDetailRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoDetailRequested&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'PhotoDetailEvent.requested(id: $id)';
}


}

/// @nodoc
abstract mixin class $PhotoDetailRequestedCopyWith<$Res> implements $PhotoDetailEventCopyWith<$Res> {
  factory $PhotoDetailRequestedCopyWith(PhotoDetailRequested value, $Res Function(PhotoDetailRequested) _then) = _$PhotoDetailRequestedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$PhotoDetailRequestedCopyWithImpl<$Res>
    implements $PhotoDetailRequestedCopyWith<$Res> {
  _$PhotoDetailRequestedCopyWithImpl(this._self, this._then);

  final PhotoDetailRequested _self;
  final $Res Function(PhotoDetailRequested) _then;

/// Create a copy of PhotoDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(PhotoDetailRequested(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class PhotoDetailRetried implements PhotoDetailEvent {
  const PhotoDetailRetried();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoDetailRetried);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhotoDetailEvent.retried()';
}


}




/// @nodoc


class PhotoDetailCacheChanged implements PhotoDetailEvent {
  const PhotoDetailCacheChanged(this.photo);
  

 final  Photo? photo;

/// Create a copy of PhotoDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoDetailCacheChangedCopyWith<PhotoDetailCacheChanged> get copyWith => _$PhotoDetailCacheChangedCopyWithImpl<PhotoDetailCacheChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoDetailCacheChanged&&(identical(other.photo, photo) || other.photo == photo));
}


@override
int get hashCode => Object.hash(runtimeType,photo);

@override
String toString() {
  return 'PhotoDetailEvent.cacheChanged(photo: $photo)';
}


}

/// @nodoc
abstract mixin class $PhotoDetailCacheChangedCopyWith<$Res> implements $PhotoDetailEventCopyWith<$Res> {
  factory $PhotoDetailCacheChangedCopyWith(PhotoDetailCacheChanged value, $Res Function(PhotoDetailCacheChanged) _then) = _$PhotoDetailCacheChangedCopyWithImpl;
@useResult
$Res call({
 Photo? photo
});


$PhotoCopyWith<$Res>? get photo;

}
/// @nodoc
class _$PhotoDetailCacheChangedCopyWithImpl<$Res>
    implements $PhotoDetailCacheChangedCopyWith<$Res> {
  _$PhotoDetailCacheChangedCopyWithImpl(this._self, this._then);

  final PhotoDetailCacheChanged _self;
  final $Res Function(PhotoDetailCacheChanged) _then;

/// Create a copy of PhotoDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? photo = freezed,}) {
  return _then(PhotoDetailCacheChanged(
freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as Photo?,
  ));
}

/// Create a copy of PhotoDetailEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoCopyWith<$Res>? get photo {
    if (_self.photo == null) {
    return null;
  }

  return $PhotoCopyWith<$Res>(_self.photo!, (value) {
    return _then(_self.copyWith(photo: value));
  });
}
}

// dart format on
