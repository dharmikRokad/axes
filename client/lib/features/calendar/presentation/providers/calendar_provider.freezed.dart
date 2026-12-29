// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calendar_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CalendarOptionsState {

 bool get includeHabits; bool get includeCountdowns; bool get showCompleted; EventType? get typeFilter;
/// Create a copy of CalendarOptionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarOptionsStateCopyWith<CalendarOptionsState> get copyWith => _$CalendarOptionsStateCopyWithImpl<CalendarOptionsState>(this as CalendarOptionsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CalendarOptionsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarOptionsState&&(identical(other.includeHabits, _this.includeHabits) || other.includeHabits == _this.includeHabits)&&(identical(other.includeCountdowns, _this.includeCountdowns) || other.includeCountdowns == _this.includeCountdowns)&&(identical(other.showCompleted, _this.showCompleted) || other.showCompleted == _this.showCompleted)&&(identical(other.typeFilter, _this.typeFilter) || other.typeFilter == _this.typeFilter));
}


@override
int get hashCode {
  final _this = this as CalendarOptionsState;
  return Object.hash(runtimeType,_this.includeHabits,_this.includeCountdowns,_this.showCompleted,_this.typeFilter);
}

@override
String toString() {
  final _this = this as CalendarOptionsState;
  return 'CalendarOptionsState(includeHabits: ${_this.includeHabits}, includeCountdowns: ${_this.includeCountdowns}, showCompleted: ${_this.showCompleted}, typeFilter: ${_this.typeFilter})';
}


}

/// @nodoc
abstract mixin class $CalendarOptionsStateCopyWith<$Res>  {
  factory $CalendarOptionsStateCopyWith(CalendarOptionsState value, $Res Function(CalendarOptionsState) _then) = _$CalendarOptionsStateCopyWithImpl;
@useResult
$Res call({
 bool includeHabits, bool includeCountdowns, bool showCompleted, EventType? typeFilter
});




}
/// @nodoc
class _$CalendarOptionsStateCopyWithImpl<$Res>
    implements $CalendarOptionsStateCopyWith<$Res> {
  _$CalendarOptionsStateCopyWithImpl(this._self, this._then);

  final CalendarOptionsState _self;
  final $Res Function(CalendarOptionsState) _then;

/// Create a copy of CalendarOptionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? includeHabits = null,Object? includeCountdowns = null,Object? showCompleted = null,Object? typeFilter = freezed,}) {
  return _then(CalendarOptionsState(
includeHabits: null == includeHabits ? _self.includeHabits : includeHabits // ignore: cast_nullable_to_non_nullable
as bool,includeCountdowns: null == includeCountdowns ? _self.includeCountdowns : includeCountdowns // ignore: cast_nullable_to_non_nullable
as bool,showCompleted: null == showCompleted ? _self.showCompleted : showCompleted // ignore: cast_nullable_to_non_nullable
as bool,typeFilter: freezed == typeFilter ? _self.typeFilter : typeFilter // ignore: cast_nullable_to_non_nullable
as EventType?,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarOptionsState].
extension CalendarOptionsStatePatterns on CalendarOptionsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarOptionsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarOptionsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarOptionsState value)  $default,){
final _that = this;
switch (_that) {
case _CalendarOptionsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarOptionsState value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarOptionsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool includeHabits,  bool includeCountdowns,  bool showCompleted,  EventType? typeFilter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarOptionsState() when $default != null:
return $default(_that.includeHabits,_that.includeCountdowns,_that.showCompleted,_that.typeFilter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool includeHabits,  bool includeCountdowns,  bool showCompleted,  EventType? typeFilter)  $default,) {final _that = this;
switch (_that) {
case _CalendarOptionsState():
return $default(_that.includeHabits,_that.includeCountdowns,_that.showCompleted,_that.typeFilter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool includeHabits,  bool includeCountdowns,  bool showCompleted,  EventType? typeFilter)?  $default,) {final _that = this;
switch (_that) {
case _CalendarOptionsState() when $default != null:
return $default(_that.includeHabits,_that.includeCountdowns,_that.showCompleted,_that.typeFilter);case _:
  return null;

}
}

}

/// @nodoc


class _CalendarOptionsState implements CalendarOptionsState {
  const _CalendarOptionsState({this.includeHabits = true, this.includeCountdowns = true, this.showCompleted = true, this.typeFilter});
  

@override@JsonKey() final  bool includeHabits;
@override@JsonKey() final  bool includeCountdowns;
@override@JsonKey() final  bool showCompleted;
@override final  EventType? typeFilter;

/// Create a copy of CalendarOptionsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarOptionsStateCopyWith<_CalendarOptionsState> get copyWith => __$CalendarOptionsStateCopyWithImpl<_CalendarOptionsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarOptionsState&&(identical(other.includeHabits, includeHabits) || other.includeHabits == includeHabits)&&(identical(other.includeCountdowns, includeCountdowns) || other.includeCountdowns == includeCountdowns)&&(identical(other.showCompleted, showCompleted) || other.showCompleted == showCompleted)&&(identical(other.typeFilter, typeFilter) || other.typeFilter == typeFilter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,includeHabits,includeCountdowns,showCompleted,typeFilter);
}

@override
String toString() {
    return 'CalendarOptionsState(includeHabits: $includeHabits, includeCountdowns: $includeCountdowns, showCompleted: $showCompleted, typeFilter: $typeFilter)';
}


}

/// @nodoc
abstract mixin class _$CalendarOptionsStateCopyWith<$Res> implements $CalendarOptionsStateCopyWith<$Res> {
  factory _$CalendarOptionsStateCopyWith(_CalendarOptionsState value, $Res Function(_CalendarOptionsState) _then) = __$CalendarOptionsStateCopyWithImpl;
@override @useResult
$Res call({
 bool includeHabits, bool includeCountdowns, bool showCompleted, EventType? typeFilter
});




}
/// @nodoc
class __$CalendarOptionsStateCopyWithImpl<$Res>
    implements _$CalendarOptionsStateCopyWith<$Res> {
  __$CalendarOptionsStateCopyWithImpl(this._self, this._then);

  final _CalendarOptionsState _self;
  final $Res Function(_CalendarOptionsState) _then;

/// Create a copy of CalendarOptionsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? includeHabits = null,Object? includeCountdowns = null,Object? showCompleted = null,Object? typeFilter = freezed,}) {
  return _then(_CalendarOptionsState(
includeHabits: null == includeHabits ? _self.includeHabits : includeHabits // ignore: cast_nullable_to_non_nullable
as bool,includeCountdowns: null == includeCountdowns ? _self.includeCountdowns : includeCountdowns // ignore: cast_nullable_to_non_nullable
as bool,showCompleted: null == showCompleted ? _self.showCompleted : showCompleted // ignore: cast_nullable_to_non_nullable
as bool,typeFilter: freezed == typeFilter ? _self.typeFilter : typeFilter // ignore: cast_nullable_to_non_nullable
as EventType?,
  ));
}


}

// dart format on
