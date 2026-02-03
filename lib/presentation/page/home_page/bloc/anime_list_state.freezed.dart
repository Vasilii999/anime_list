// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'anime_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AnimeListState {

 EventState get eventState; int get page; List<Query$AnimeList$Page$media?> get animeList; String? get message; bool get hasMore;
/// Create a copy of AnimeListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnimeListStateCopyWith<AnimeListState> get copyWith => _$AnimeListStateCopyWithImpl<AnimeListState>(this as AnimeListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnimeListState&&(identical(other.eventState, eventState) || other.eventState == eventState)&&(identical(other.page, page) || other.page == page)&&const DeepCollectionEquality().equals(other.animeList, animeList)&&(identical(other.message, message) || other.message == message)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}


@override
int get hashCode => Object.hash(runtimeType,eventState,page,const DeepCollectionEquality().hash(animeList),message,hasMore);

@override
String toString() {
  return 'AnimeListState(eventState: $eventState, page: $page, animeList: $animeList, message: $message, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class $AnimeListStateCopyWith<$Res>  {
  factory $AnimeListStateCopyWith(AnimeListState value, $Res Function(AnimeListState) _then) = _$AnimeListStateCopyWithImpl;
@useResult
$Res call({
 EventState eventState, int page, List<Query$AnimeList$Page$media?> animeList, String? message, bool hasMore
});




}
/// @nodoc
class _$AnimeListStateCopyWithImpl<$Res>
    implements $AnimeListStateCopyWith<$Res> {
  _$AnimeListStateCopyWithImpl(this._self, this._then);

  final AnimeListState _self;
  final $Res Function(AnimeListState) _then;

/// Create a copy of AnimeListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventState = null,Object? page = null,Object? animeList = null,Object? message = freezed,Object? hasMore = null,}) {
  return _then(_self.copyWith(
eventState: null == eventState ? _self.eventState : eventState // ignore: cast_nullable_to_non_nullable
as EventState,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,animeList: null == animeList ? _self.animeList : animeList // ignore: cast_nullable_to_non_nullable
as List<Query$AnimeList$Page$media?>,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AnimeListState].
extension AnimeListStatePatterns on AnimeListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnimeListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnimeListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnimeListState value)  $default,){
final _that = this;
switch (_that) {
case _AnimeListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnimeListState value)?  $default,){
final _that = this;
switch (_that) {
case _AnimeListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EventState eventState,  int page,  List<Query$AnimeList$Page$media?> animeList,  String? message,  bool hasMore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnimeListState() when $default != null:
return $default(_that.eventState,_that.page,_that.animeList,_that.message,_that.hasMore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EventState eventState,  int page,  List<Query$AnimeList$Page$media?> animeList,  String? message,  bool hasMore)  $default,) {final _that = this;
switch (_that) {
case _AnimeListState():
return $default(_that.eventState,_that.page,_that.animeList,_that.message,_that.hasMore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EventState eventState,  int page,  List<Query$AnimeList$Page$media?> animeList,  String? message,  bool hasMore)?  $default,) {final _that = this;
switch (_that) {
case _AnimeListState() when $default != null:
return $default(_that.eventState,_that.page,_that.animeList,_that.message,_that.hasMore);case _:
  return null;

}
}

}

/// @nodoc


class _AnimeListState implements AnimeListState {
  const _AnimeListState({this.eventState = EventState.initial, this.page = 1, final  List<Query$AnimeList$Page$media?> animeList = const [], this.message, this.hasMore = true}): _animeList = animeList;
  

@override@JsonKey() final  EventState eventState;
@override@JsonKey() final  int page;
 final  List<Query$AnimeList$Page$media?> _animeList;
@override@JsonKey() List<Query$AnimeList$Page$media?> get animeList {
  if (_animeList is EqualUnmodifiableListView) return _animeList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_animeList);
}

@override final  String? message;
@override@JsonKey() final  bool hasMore;

/// Create a copy of AnimeListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnimeListStateCopyWith<_AnimeListState> get copyWith => __$AnimeListStateCopyWithImpl<_AnimeListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnimeListState&&(identical(other.eventState, eventState) || other.eventState == eventState)&&(identical(other.page, page) || other.page == page)&&const DeepCollectionEquality().equals(other._animeList, _animeList)&&(identical(other.message, message) || other.message == message)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}


@override
int get hashCode => Object.hash(runtimeType,eventState,page,const DeepCollectionEquality().hash(_animeList),message,hasMore);

@override
String toString() {
  return 'AnimeListState(eventState: $eventState, page: $page, animeList: $animeList, message: $message, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class _$AnimeListStateCopyWith<$Res> implements $AnimeListStateCopyWith<$Res> {
  factory _$AnimeListStateCopyWith(_AnimeListState value, $Res Function(_AnimeListState) _then) = __$AnimeListStateCopyWithImpl;
@override @useResult
$Res call({
 EventState eventState, int page, List<Query$AnimeList$Page$media?> animeList, String? message, bool hasMore
});




}
/// @nodoc
class __$AnimeListStateCopyWithImpl<$Res>
    implements _$AnimeListStateCopyWith<$Res> {
  __$AnimeListStateCopyWithImpl(this._self, this._then);

  final _AnimeListState _self;
  final $Res Function(_AnimeListState) _then;

/// Create a copy of AnimeListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventState = null,Object? page = null,Object? animeList = null,Object? message = freezed,Object? hasMore = null,}) {
  return _then(_AnimeListState(
eventState: null == eventState ? _self.eventState : eventState // ignore: cast_nullable_to_non_nullable
as EventState,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,animeList: null == animeList ? _self._animeList : animeList // ignore: cast_nullable_to_non_nullable
as List<Query$AnimeList$Page$media?>,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
