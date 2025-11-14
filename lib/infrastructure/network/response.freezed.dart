// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Response<T> {

 T get data; int get statusCode; Map<String, String> get headers;
/// Create a copy of Response
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResponseCopyWith<T, Response<T>> get copyWith => _$ResponseCopyWithImpl<T, Response<T>>(this as Response<T>, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Response<T>&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&const DeepCollectionEquality().equals(other.headers, headers));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),statusCode,const DeepCollectionEquality().hash(headers));

@override
String toString() {
  return 'Response<$T>(data: $data, statusCode: $statusCode, headers: $headers)';
}


}

/// @nodoc
abstract mixin class $ResponseCopyWith<T,$Res>  {
  factory $ResponseCopyWith(Response<T> value, $Res Function(Response<T>) _then) = _$ResponseCopyWithImpl;
@useResult
$Res call({
 T data, int statusCode, Map<String, String> headers
});




}
/// @nodoc
class _$ResponseCopyWithImpl<T,$Res>
    implements $ResponseCopyWith<T, $Res> {
  _$ResponseCopyWithImpl(this._self, this._then);

  final Response<T> _self;
  final $Res Function(Response<T>) _then;

/// Create a copy of Response
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = freezed,Object? statusCode = null,Object? headers = null,}) {
  return _then(_self.copyWith(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,headers: null == headers ? _self.headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Response].
extension ResponsePatterns<T> on Response<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Response<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Response() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Response<T> value)  $default,){
final _that = this;
switch (_that) {
case _Response():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Response<T> value)?  $default,){
final _that = this;
switch (_that) {
case _Response() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( T data,  int statusCode,  Map<String, String> headers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Response() when $default != null:
return $default(_that.data,_that.statusCode,_that.headers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( T data,  int statusCode,  Map<String, String> headers)  $default,) {final _that = this;
switch (_that) {
case _Response():
return $default(_that.data,_that.statusCode,_that.headers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( T data,  int statusCode,  Map<String, String> headers)?  $default,) {final _that = this;
switch (_that) {
case _Response() when $default != null:
return $default(_that.data,_that.statusCode,_that.headers);case _:
  return null;

}
}

}

/// @nodoc


class _Response<T> implements Response<T> {
  const _Response({required this.data, required this.statusCode, required final  Map<String, String> headers}): _headers = headers;
  

@override final  T data;
@override final  int statusCode;
 final  Map<String, String> _headers;
@override Map<String, String> get headers {
  if (_headers is EqualUnmodifiableMapView) return _headers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_headers);
}


/// Create a copy of Response
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResponseCopyWith<T, _Response<T>> get copyWith => __$ResponseCopyWithImpl<T, _Response<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Response<T>&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&const DeepCollectionEquality().equals(other._headers, _headers));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),statusCode,const DeepCollectionEquality().hash(_headers));

@override
String toString() {
  return 'Response<$T>(data: $data, statusCode: $statusCode, headers: $headers)';
}


}

/// @nodoc
abstract mixin class _$ResponseCopyWith<T,$Res> implements $ResponseCopyWith<T, $Res> {
  factory _$ResponseCopyWith(_Response<T> value, $Res Function(_Response<T>) _then) = __$ResponseCopyWithImpl;
@override @useResult
$Res call({
 T data, int statusCode, Map<String, String> headers
});




}
/// @nodoc
class __$ResponseCopyWithImpl<T,$Res>
    implements _$ResponseCopyWith<T, $Res> {
  __$ResponseCopyWithImpl(this._self, this._then);

  final _Response<T> _self;
  final $Res Function(_Response<T>) _then;

/// Create a copy of Response
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = freezed,Object? statusCode = null,Object? headers = null,}) {
  return _then(_Response<T>(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,headers: null == headers ? _self._headers : headers // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

// dart format on
