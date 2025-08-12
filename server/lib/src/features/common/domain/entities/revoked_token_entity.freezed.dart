// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'revoked_token_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RevokedTokenEntity {

 String get token;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of RevokedTokenEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RevokedTokenEntityCopyWith<RevokedTokenEntity> get copyWith => _$RevokedTokenEntityCopyWithImpl<RevokedTokenEntity>(this as RevokedTokenEntity, _$identity);

  /// Serializes this RevokedTokenEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RevokedTokenEntity&&(identical(other.token, token) || other.token == token)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,createdAt);

@override
String toString() {
  return 'RevokedTokenEntity(token: $token, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $RevokedTokenEntityCopyWith<$Res>  {
  factory $RevokedTokenEntityCopyWith(RevokedTokenEntity value, $Res Function(RevokedTokenEntity) _then) = _$RevokedTokenEntityCopyWithImpl;
@useResult
$Res call({
 String token,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$RevokedTokenEntityCopyWithImpl<$Res>
    implements $RevokedTokenEntityCopyWith<$Res> {
  _$RevokedTokenEntityCopyWithImpl(this._self, this._then);

  final RevokedTokenEntity _self;
  final $Res Function(RevokedTokenEntity) _then;

/// Create a copy of RevokedTokenEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [RevokedTokenEntity].
extension RevokedTokenEntityPatterns on RevokedTokenEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RevokedTokenEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RevokedTokenEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RevokedTokenEntity value)  $default,){
final _that = this;
switch (_that) {
case _RevokedTokenEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RevokedTokenEntity value)?  $default,){
final _that = this;
switch (_that) {
case _RevokedTokenEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String token, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RevokedTokenEntity() when $default != null:
return $default(_that.token,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String token, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _RevokedTokenEntity():
return $default(_that.token,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String token, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _RevokedTokenEntity() when $default != null:
return $default(_that.token,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RevokedTokenEntity extends RevokedTokenEntity {
  const _RevokedTokenEntity({required this.token, @JsonKey(name: 'created_at') required this.createdAt}): super._();
  factory _RevokedTokenEntity.fromJson(Map<String, dynamic> json) => _$RevokedTokenEntityFromJson(json);

@override final  String token;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of RevokedTokenEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RevokedTokenEntityCopyWith<_RevokedTokenEntity> get copyWith => __$RevokedTokenEntityCopyWithImpl<_RevokedTokenEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RevokedTokenEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RevokedTokenEntity&&(identical(other.token, token) || other.token == token)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,createdAt);

@override
String toString() {
  return 'RevokedTokenEntity(token: $token, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$RevokedTokenEntityCopyWith<$Res> implements $RevokedTokenEntityCopyWith<$Res> {
  factory _$RevokedTokenEntityCopyWith(_RevokedTokenEntity value, $Res Function(_RevokedTokenEntity) _then) = __$RevokedTokenEntityCopyWithImpl;
@override @useResult
$Res call({
 String token,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$RevokedTokenEntityCopyWithImpl<$Res>
    implements _$RevokedTokenEntityCopyWith<$Res> {
  __$RevokedTokenEntityCopyWithImpl(this._self, this._then);

  final _RevokedTokenEntity _self;
  final $Res Function(_RevokedTokenEntity) _then;

/// Create a copy of RevokedTokenEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? createdAt = null,}) {
  return _then(_RevokedTokenEntity(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
