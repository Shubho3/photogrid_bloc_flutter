// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoginState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState()';
}


}

/// @nodoc
class $LoginStateCopyWith<$Res>  {
$LoginStateCopyWith(LoginState _, $Res Function(LoginState) __);
}


/// Adds pattern-matching-related methods to [LoginState].
extension LoginStatePatterns on LoginState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoginEditing value)?  editing,TResult Function( LoginSubmitting value)?  submitting,TResult Function( LoginSuccess value)?  success,TResult Function( LoginFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoginEditing() when editing != null:
return editing(_that);case LoginSubmitting() when submitting != null:
return submitting(_that);case LoginSuccess() when success != null:
return success(_that);case LoginFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoginEditing value)  editing,required TResult Function( LoginSubmitting value)  submitting,required TResult Function( LoginSuccess value)  success,required TResult Function( LoginFailure value)  failure,}){
final _that = this;
switch (_that) {
case LoginEditing():
return editing(_that);case LoginSubmitting():
return submitting(_that);case LoginSuccess():
return success(_that);case LoginFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoginEditing value)?  editing,TResult? Function( LoginSubmitting value)?  submitting,TResult? Function( LoginSuccess value)?  success,TResult? Function( LoginFailure value)?  failure,}){
final _that = this;
switch (_that) {
case LoginEditing() when editing != null:
return editing(_that);case LoginSubmitting() when submitting != null:
return submitting(_that);case LoginSuccess() when success != null:
return success(_that);case LoginFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String username,  String password)?  editing,TResult Function( String username,  String password)?  submitting,TResult Function()?  success,TResult Function( String message,  String username,  String password)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoginEditing() when editing != null:
return editing(_that.username,_that.password);case LoginSubmitting() when submitting != null:
return submitting(_that.username,_that.password);case LoginSuccess() when success != null:
return success();case LoginFailure() when failure != null:
return failure(_that.message,_that.username,_that.password);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String username,  String password)  editing,required TResult Function( String username,  String password)  submitting,required TResult Function()  success,required TResult Function( String message,  String username,  String password)  failure,}) {final _that = this;
switch (_that) {
case LoginEditing():
return editing(_that.username,_that.password);case LoginSubmitting():
return submitting(_that.username,_that.password);case LoginSuccess():
return success();case LoginFailure():
return failure(_that.message,_that.username,_that.password);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String username,  String password)?  editing,TResult? Function( String username,  String password)?  submitting,TResult? Function()?  success,TResult? Function( String message,  String username,  String password)?  failure,}) {final _that = this;
switch (_that) {
case LoginEditing() when editing != null:
return editing(_that.username,_that.password);case LoginSubmitting() when submitting != null:
return submitting(_that.username,_that.password);case LoginSuccess() when success != null:
return success();case LoginFailure() when failure != null:
return failure(_that.message,_that.username,_that.password);case _:
  return null;

}
}

}

/// @nodoc


class LoginEditing extends LoginState {
  const LoginEditing({this.username = '', this.password = ''}): super._();
  

@JsonKey() final  String username;
@JsonKey() final  String password;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginEditingCopyWith<LoginEditing> get copyWith => _$LoginEditingCopyWithImpl<LoginEditing>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginEditing&&(identical(other.username, username) || other.username == username)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,username,password);

@override
String toString() {
  return 'LoginState.editing(username: $username, password: $password)';
}


}

/// @nodoc
abstract mixin class $LoginEditingCopyWith<$Res> implements $LoginStateCopyWith<$Res> {
  factory $LoginEditingCopyWith(LoginEditing value, $Res Function(LoginEditing) _then) = _$LoginEditingCopyWithImpl;
@useResult
$Res call({
 String username, String password
});




}
/// @nodoc
class _$LoginEditingCopyWithImpl<$Res>
    implements $LoginEditingCopyWith<$Res> {
  _$LoginEditingCopyWithImpl(this._self, this._then);

  final LoginEditing _self;
  final $Res Function(LoginEditing) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? username = null,Object? password = null,}) {
  return _then(LoginEditing(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LoginSubmitting extends LoginState {
  const LoginSubmitting({required this.username, required this.password}): super._();
  

 final  String username;
 final  String password;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginSubmittingCopyWith<LoginSubmitting> get copyWith => _$LoginSubmittingCopyWithImpl<LoginSubmitting>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginSubmitting&&(identical(other.username, username) || other.username == username)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,username,password);

@override
String toString() {
  return 'LoginState.submitting(username: $username, password: $password)';
}


}

/// @nodoc
abstract mixin class $LoginSubmittingCopyWith<$Res> implements $LoginStateCopyWith<$Res> {
  factory $LoginSubmittingCopyWith(LoginSubmitting value, $Res Function(LoginSubmitting) _then) = _$LoginSubmittingCopyWithImpl;
@useResult
$Res call({
 String username, String password
});




}
/// @nodoc
class _$LoginSubmittingCopyWithImpl<$Res>
    implements $LoginSubmittingCopyWith<$Res> {
  _$LoginSubmittingCopyWithImpl(this._self, this._then);

  final LoginSubmitting _self;
  final $Res Function(LoginSubmitting) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? username = null,Object? password = null,}) {
  return _then(LoginSubmitting(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LoginSuccess extends LoginState {
  const LoginSuccess(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState.success()';
}


}




/// @nodoc


class LoginFailure extends LoginState {
  const LoginFailure({required this.message, required this.username, required this.password}): super._();
  

 final  String message;
 final  String username;
 final  String password;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginFailureCopyWith<LoginFailure> get copyWith => _$LoginFailureCopyWithImpl<LoginFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginFailure&&(identical(other.message, message) || other.message == message)&&(identical(other.username, username) || other.username == username)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,message,username,password);

@override
String toString() {
  return 'LoginState.failure(message: $message, username: $username, password: $password)';
}


}

/// @nodoc
abstract mixin class $LoginFailureCopyWith<$Res> implements $LoginStateCopyWith<$Res> {
  factory $LoginFailureCopyWith(LoginFailure value, $Res Function(LoginFailure) _then) = _$LoginFailureCopyWithImpl;
@useResult
$Res call({
 String message, String username, String password
});




}
/// @nodoc
class _$LoginFailureCopyWithImpl<$Res>
    implements $LoginFailureCopyWith<$Res> {
  _$LoginFailureCopyWithImpl(this._self, this._then);

  final LoginFailure _self;
  final $Res Function(LoginFailure) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? username = null,Object? password = null,}) {
  return _then(LoginFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
