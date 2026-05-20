// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'photos_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PhotosEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotosEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhotosEvent()';
}


}

/// @nodoc
class $PhotosEventCopyWith<$Res>  {
$PhotosEventCopyWith(PhotosEvent _, $Res Function(PhotosEvent) __);
}


/// Adds pattern-matching-related methods to [PhotosEvent].
extension PhotosEventPatterns on PhotosEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PhotosStarted value)?  started,TResult Function( PhotosNextPageRequested value)?  nextPageRequested,TResult Function( PhotosRefreshRequested value)?  refreshRequested,TResult Function( PhotosRetryRequested value)?  retryRequested,TResult Function( PhotosCacheChanged value)?  cacheChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PhotosStarted() when started != null:
return started(_that);case PhotosNextPageRequested() when nextPageRequested != null:
return nextPageRequested(_that);case PhotosRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case PhotosRetryRequested() when retryRequested != null:
return retryRequested(_that);case PhotosCacheChanged() when cacheChanged != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PhotosStarted value)  started,required TResult Function( PhotosNextPageRequested value)  nextPageRequested,required TResult Function( PhotosRefreshRequested value)  refreshRequested,required TResult Function( PhotosRetryRequested value)  retryRequested,required TResult Function( PhotosCacheChanged value)  cacheChanged,}){
final _that = this;
switch (_that) {
case PhotosStarted():
return started(_that);case PhotosNextPageRequested():
return nextPageRequested(_that);case PhotosRefreshRequested():
return refreshRequested(_that);case PhotosRetryRequested():
return retryRequested(_that);case PhotosCacheChanged():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PhotosStarted value)?  started,TResult? Function( PhotosNextPageRequested value)?  nextPageRequested,TResult? Function( PhotosRefreshRequested value)?  refreshRequested,TResult? Function( PhotosRetryRequested value)?  retryRequested,TResult? Function( PhotosCacheChanged value)?  cacheChanged,}){
final _that = this;
switch (_that) {
case PhotosStarted() when started != null:
return started(_that);case PhotosNextPageRequested() when nextPageRequested != null:
return nextPageRequested(_that);case PhotosRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case PhotosRetryRequested() when retryRequested != null:
return retryRequested(_that);case PhotosCacheChanged() when cacheChanged != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  nextPageRequested,TResult Function()?  refreshRequested,TResult Function()?  retryRequested,TResult Function( List<Photo> photos)?  cacheChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PhotosStarted() when started != null:
return started();case PhotosNextPageRequested() when nextPageRequested != null:
return nextPageRequested();case PhotosRefreshRequested() when refreshRequested != null:
return refreshRequested();case PhotosRetryRequested() when retryRequested != null:
return retryRequested();case PhotosCacheChanged() when cacheChanged != null:
return cacheChanged(_that.photos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  nextPageRequested,required TResult Function()  refreshRequested,required TResult Function()  retryRequested,required TResult Function( List<Photo> photos)  cacheChanged,}) {final _that = this;
switch (_that) {
case PhotosStarted():
return started();case PhotosNextPageRequested():
return nextPageRequested();case PhotosRefreshRequested():
return refreshRequested();case PhotosRetryRequested():
return retryRequested();case PhotosCacheChanged():
return cacheChanged(_that.photos);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  nextPageRequested,TResult? Function()?  refreshRequested,TResult? Function()?  retryRequested,TResult? Function( List<Photo> photos)?  cacheChanged,}) {final _that = this;
switch (_that) {
case PhotosStarted() when started != null:
return started();case PhotosNextPageRequested() when nextPageRequested != null:
return nextPageRequested();case PhotosRefreshRequested() when refreshRequested != null:
return refreshRequested();case PhotosRetryRequested() when retryRequested != null:
return retryRequested();case PhotosCacheChanged() when cacheChanged != null:
return cacheChanged(_that.photos);case _:
  return null;

}
}

}

/// @nodoc


class PhotosStarted implements PhotosEvent {
  const PhotosStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotosStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhotosEvent.started()';
}


}




/// @nodoc


class PhotosNextPageRequested implements PhotosEvent {
  const PhotosNextPageRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotosNextPageRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhotosEvent.nextPageRequested()';
}


}




/// @nodoc


class PhotosRefreshRequested implements PhotosEvent {
  const PhotosRefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotosRefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhotosEvent.refreshRequested()';
}


}




/// @nodoc


class PhotosRetryRequested implements PhotosEvent {
  const PhotosRetryRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotosRetryRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhotosEvent.retryRequested()';
}


}




/// @nodoc


class PhotosCacheChanged implements PhotosEvent {
  const PhotosCacheChanged(final  List<Photo> photos): _photos = photos;
  

 final  List<Photo> _photos;
 List<Photo> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}


/// Create a copy of PhotosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotosCacheChangedCopyWith<PhotosCacheChanged> get copyWith => _$PhotosCacheChangedCopyWithImpl<PhotosCacheChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotosCacheChanged&&const DeepCollectionEquality().equals(other._photos, _photos));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_photos));

@override
String toString() {
  return 'PhotosEvent.cacheChanged(photos: $photos)';
}


}

/// @nodoc
abstract mixin class $PhotosCacheChangedCopyWith<$Res> implements $PhotosEventCopyWith<$Res> {
  factory $PhotosCacheChangedCopyWith(PhotosCacheChanged value, $Res Function(PhotosCacheChanged) _then) = _$PhotosCacheChangedCopyWithImpl;
@useResult
$Res call({
 List<Photo> photos
});




}
/// @nodoc
class _$PhotosCacheChangedCopyWithImpl<$Res>
    implements $PhotosCacheChangedCopyWith<$Res> {
  _$PhotosCacheChangedCopyWithImpl(this._self, this._then);

  final PhotosCacheChanged _self;
  final $Res Function(PhotosCacheChanged) _then;

/// Create a copy of PhotosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? photos = null,}) {
  return _then(PhotosCacheChanged(
null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<Photo>,
  ));
}


}

// dart format on
