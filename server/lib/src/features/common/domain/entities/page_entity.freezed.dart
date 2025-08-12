// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'page_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PageEntity<T> {

 int get page;@JsonKey(name: 'per_page') int get perPage; int get total; List<T> get data;@JsonKey(name: 'has_next') bool get hasNext;@JsonKey(name: 'has_previous') bool get hasPrevious;
/// Create a copy of PageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PageEntityCopyWith<T, PageEntity<T>> get copyWith => _$PageEntityCopyWithImpl<T, PageEntity<T>>(this as PageEntity<T>, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PageEntity<T>&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.hasPrevious, hasPrevious) || other.hasPrevious == hasPrevious));
}


@override
int get hashCode => Object.hash(runtimeType,page,perPage,total,const DeepCollectionEquality().hash(data),hasNext,hasPrevious);

@override
String toString() {
  return 'PageEntity<$T>(page: $page, perPage: $perPage, total: $total, data: $data, hasNext: $hasNext, hasPrevious: $hasPrevious)';
}


}

/// @nodoc
abstract mixin class $PageEntityCopyWith<T,$Res>  {
  factory $PageEntityCopyWith(PageEntity<T> value, $Res Function(PageEntity<T>) _then) = _$PageEntityCopyWithImpl;
@useResult
$Res call({
 int page,@JsonKey(name: 'per_page') int perPage, int total, List<T> data,@JsonKey(name: 'has_next') bool hasNext,@JsonKey(name: 'has_previous') bool hasPrevious
});




}
/// @nodoc
class _$PageEntityCopyWithImpl<T,$Res>
    implements $PageEntityCopyWith<T, $Res> {
  _$PageEntityCopyWithImpl(this._self, this._then);

  final PageEntity<T> _self;
  final $Res Function(PageEntity<T>) _then;

/// Create a copy of PageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,Object? perPage = null,Object? total = null,Object? data = null,Object? hasNext = null,Object? hasPrevious = null,}) {
  return _then(_self.copyWith(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<T>,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,hasPrevious: null == hasPrevious ? _self.hasPrevious : hasPrevious // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PageEntity].
extension PageEntityPatterns<T> on PageEntity<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PageEntity<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PageEntity<T> value)  $default,){
final _that = this;
switch (_that) {
case _PageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PageEntity<T> value)?  $default,){
final _that = this;
switch (_that) {
case _PageEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int page, @JsonKey(name: 'per_page')  int perPage,  int total,  List<T> data, @JsonKey(name: 'has_next')  bool hasNext, @JsonKey(name: 'has_previous')  bool hasPrevious)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PageEntity() when $default != null:
return $default(_that.page,_that.perPage,_that.total,_that.data,_that.hasNext,_that.hasPrevious);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int page, @JsonKey(name: 'per_page')  int perPage,  int total,  List<T> data, @JsonKey(name: 'has_next')  bool hasNext, @JsonKey(name: 'has_previous')  bool hasPrevious)  $default,) {final _that = this;
switch (_that) {
case _PageEntity():
return $default(_that.page,_that.perPage,_that.total,_that.data,_that.hasNext,_that.hasPrevious);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int page, @JsonKey(name: 'per_page')  int perPage,  int total,  List<T> data, @JsonKey(name: 'has_next')  bool hasNext, @JsonKey(name: 'has_previous')  bool hasPrevious)?  $default,) {final _that = this;
switch (_that) {
case _PageEntity() when $default != null:
return $default(_that.page,_that.perPage,_that.total,_that.data,_that.hasNext,_that.hasPrevious);case _:
  return null;

}
}

}

/// @nodoc


class _PageEntity<T> extends PageEntity<T> {
  const _PageEntity({required this.page, @JsonKey(name: 'per_page') required this.perPage, required this.total, required final  List<T> data, @JsonKey(name: 'has_next') required this.hasNext, @JsonKey(name: 'has_previous') required this.hasPrevious}): _data = data,super._();
  

@override final  int page;
@override@JsonKey(name: 'per_page') final  int perPage;
@override final  int total;
 final  List<T> _data;
@override List<T> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override@JsonKey(name: 'has_next') final  bool hasNext;
@override@JsonKey(name: 'has_previous') final  bool hasPrevious;

/// Create a copy of PageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageEntityCopyWith<T, _PageEntity<T>> get copyWith => __$PageEntityCopyWithImpl<T, _PageEntity<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageEntity<T>&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.hasPrevious, hasPrevious) || other.hasPrevious == hasPrevious));
}


@override
int get hashCode => Object.hash(runtimeType,page,perPage,total,const DeepCollectionEquality().hash(_data),hasNext,hasPrevious);

@override
String toString() {
  return 'PageEntity<$T>(page: $page, perPage: $perPage, total: $total, data: $data, hasNext: $hasNext, hasPrevious: $hasPrevious)';
}


}

/// @nodoc
abstract mixin class _$PageEntityCopyWith<T,$Res> implements $PageEntityCopyWith<T, $Res> {
  factory _$PageEntityCopyWith(_PageEntity<T> value, $Res Function(_PageEntity<T>) _then) = __$PageEntityCopyWithImpl;
@override @useResult
$Res call({
 int page,@JsonKey(name: 'per_page') int perPage, int total, List<T> data,@JsonKey(name: 'has_next') bool hasNext,@JsonKey(name: 'has_previous') bool hasPrevious
});




}
/// @nodoc
class __$PageEntityCopyWithImpl<T,$Res>
    implements _$PageEntityCopyWith<T, $Res> {
  __$PageEntityCopyWithImpl(this._self, this._then);

  final _PageEntity<T> _self;
  final $Res Function(_PageEntity<T>) _then;

/// Create a copy of PageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,Object? perPage = null,Object? total = null,Object? data = null,Object? hasNext = null,Object? hasPrevious = null,}) {
  return _then(_PageEntity<T>(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<T>,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,hasPrevious: null == hasPrevious ? _self.hasPrevious : hasPrevious // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
