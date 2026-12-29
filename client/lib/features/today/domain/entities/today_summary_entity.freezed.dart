// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'today_summary_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TodayCountsEntity {

 int get overdue; int get events; int get tasks; int get habits; int get countdowns; int get completed; int get activeTotal;
/// Create a copy of TodayCountsEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodayCountsEntityCopyWith<TodayCountsEntity> get copyWith => _$TodayCountsEntityCopyWithImpl<TodayCountsEntity>(this as TodayCountsEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TodayCountsEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodayCountsEntity&&(identical(other.overdue, _this.overdue) || other.overdue == _this.overdue)&&(identical(other.events, _this.events) || other.events == _this.events)&&(identical(other.tasks, _this.tasks) || other.tasks == _this.tasks)&&(identical(other.habits, _this.habits) || other.habits == _this.habits)&&(identical(other.countdowns, _this.countdowns) || other.countdowns == _this.countdowns)&&(identical(other.completed, _this.completed) || other.completed == _this.completed)&&(identical(other.activeTotal, _this.activeTotal) || other.activeTotal == _this.activeTotal));
}


@override
int get hashCode {
  final _this = this as TodayCountsEntity;
  return Object.hash(runtimeType,_this.overdue,_this.events,_this.tasks,_this.habits,_this.countdowns,_this.completed,_this.activeTotal);
}

@override
String toString() {
  final _this = this as TodayCountsEntity;
  return 'TodayCountsEntity(overdue: ${_this.overdue}, events: ${_this.events}, tasks: ${_this.tasks}, habits: ${_this.habits}, countdowns: ${_this.countdowns}, completed: ${_this.completed}, activeTotal: ${_this.activeTotal})';
}


}

/// @nodoc
abstract mixin class $TodayCountsEntityCopyWith<$Res>  {
  factory $TodayCountsEntityCopyWith(TodayCountsEntity value, $Res Function(TodayCountsEntity) _then) = _$TodayCountsEntityCopyWithImpl;
@useResult
$Res call({
 int overdue, int events, int tasks, int habits, int countdowns, int completed, int activeTotal
});




}
/// @nodoc
class _$TodayCountsEntityCopyWithImpl<$Res>
    implements $TodayCountsEntityCopyWith<$Res> {
  _$TodayCountsEntityCopyWithImpl(this._self, this._then);

  final TodayCountsEntity _self;
  final $Res Function(TodayCountsEntity) _then;

/// Create a copy of TodayCountsEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? overdue = null,Object? events = null,Object? tasks = null,Object? habits = null,Object? countdowns = null,Object? completed = null,Object? activeTotal = null,}) {
  return _then(TodayCountsEntity(
overdue: null == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as int,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as int,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as int,habits: null == habits ? _self.habits : habits // ignore: cast_nullable_to_non_nullable
as int,countdowns: null == countdowns ? _self.countdowns : countdowns // ignore: cast_nullable_to_non_nullable
as int,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as int,activeTotal: null == activeTotal ? _self.activeTotal : activeTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TodayCountsEntity].
extension TodayCountsEntityPatterns on TodayCountsEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodayCountsEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodayCountsEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodayCountsEntity value)  $default,){
final _that = this;
switch (_that) {
case _TodayCountsEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodayCountsEntity value)?  $default,){
final _that = this;
switch (_that) {
case _TodayCountsEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int overdue,  int events,  int tasks,  int habits,  int countdowns,  int completed,  int activeTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodayCountsEntity() when $default != null:
return $default(_that.overdue,_that.events,_that.tasks,_that.habits,_that.countdowns,_that.completed,_that.activeTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int overdue,  int events,  int tasks,  int habits,  int countdowns,  int completed,  int activeTotal)  $default,) {final _that = this;
switch (_that) {
case _TodayCountsEntity():
return $default(_that.overdue,_that.events,_that.tasks,_that.habits,_that.countdowns,_that.completed,_that.activeTotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int overdue,  int events,  int tasks,  int habits,  int countdowns,  int completed,  int activeTotal)?  $default,) {final _that = this;
switch (_that) {
case _TodayCountsEntity() when $default != null:
return $default(_that.overdue,_that.events,_that.tasks,_that.habits,_that.countdowns,_that.completed,_that.activeTotal);case _:
  return null;

}
}

}

/// @nodoc


class _TodayCountsEntity implements TodayCountsEntity {
  const _TodayCountsEntity({this.overdue = 0, this.events = 0, this.tasks = 0, this.habits = 0, this.countdowns = 0, this.completed = 0, this.activeTotal = 0});
  

@override@JsonKey() final  int overdue;
@override@JsonKey() final  int events;
@override@JsonKey() final  int tasks;
@override@JsonKey() final  int habits;
@override@JsonKey() final  int countdowns;
@override@JsonKey() final  int completed;
@override@JsonKey() final  int activeTotal;

/// Create a copy of TodayCountsEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodayCountsEntityCopyWith<_TodayCountsEntity> get copyWith => __$TodayCountsEntityCopyWithImpl<_TodayCountsEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodayCountsEntity&&(identical(other.overdue, overdue) || other.overdue == overdue)&&(identical(other.events, events) || other.events == events)&&(identical(other.tasks, tasks) || other.tasks == tasks)&&(identical(other.habits, habits) || other.habits == habits)&&(identical(other.countdowns, countdowns) || other.countdowns == countdowns)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.activeTotal, activeTotal) || other.activeTotal == activeTotal));
}


@override
int get hashCode {
    return Object.hash(runtimeType,overdue,events,tasks,habits,countdowns,completed,activeTotal);
}

@override
String toString() {
    return 'TodayCountsEntity(overdue: $overdue, events: $events, tasks: $tasks, habits: $habits, countdowns: $countdowns, completed: $completed, activeTotal: $activeTotal)';
}


}

/// @nodoc
abstract mixin class _$TodayCountsEntityCopyWith<$Res> implements $TodayCountsEntityCopyWith<$Res> {
  factory _$TodayCountsEntityCopyWith(_TodayCountsEntity value, $Res Function(_TodayCountsEntity) _then) = __$TodayCountsEntityCopyWithImpl;
@override @useResult
$Res call({
 int overdue, int events, int tasks, int habits, int countdowns, int completed, int activeTotal
});




}
/// @nodoc
class __$TodayCountsEntityCopyWithImpl<$Res>
    implements _$TodayCountsEntityCopyWith<$Res> {
  __$TodayCountsEntityCopyWithImpl(this._self, this._then);

  final _TodayCountsEntity _self;
  final $Res Function(_TodayCountsEntity) _then;

/// Create a copy of TodayCountsEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? overdue = null,Object? events = null,Object? tasks = null,Object? habits = null,Object? countdowns = null,Object? completed = null,Object? activeTotal = null,}) {
  return _then(_TodayCountsEntity(
overdue: null == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as int,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as int,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as int,habits: null == habits ? _self.habits : habits // ignore: cast_nullable_to_non_nullable
as int,countdowns: null == countdowns ? _self.countdowns : countdowns // ignore: cast_nullable_to_non_nullable
as int,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as int,activeTotal: null == activeTotal ? _self.activeTotal : activeTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$TodaySummaryEntity {

 String get date; List<EventEntity> get overdue; List<EventEntity> get events; List<EventEntity> get tasks; List<HabitEntity> get habits; List<CountdownEntity> get countdowns; List<EventEntity> get completed; TodayCountsEntity get counts;
/// Create a copy of TodaySummaryEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodaySummaryEntityCopyWith<TodaySummaryEntity> get copyWith => _$TodaySummaryEntityCopyWithImpl<TodaySummaryEntity>(this as TodaySummaryEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TodaySummaryEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodaySummaryEntity&&(identical(other.date, _this.date) || other.date == _this.date)&&const DeepCollectionEquality().equals(other.overdue, _this.overdue)&&const DeepCollectionEquality().equals(other.events, _this.events)&&const DeepCollectionEquality().equals(other.tasks, _this.tasks)&&const DeepCollectionEquality().equals(other.habits, _this.habits)&&const DeepCollectionEquality().equals(other.countdowns, _this.countdowns)&&const DeepCollectionEquality().equals(other.completed, _this.completed)&&(identical(other.counts, _this.counts) || other.counts == _this.counts));
}


@override
int get hashCode {
  final _this = this as TodaySummaryEntity;
  return Object.hash(runtimeType,_this.date,const DeepCollectionEquality().hash(_this.overdue),const DeepCollectionEquality().hash(_this.events),const DeepCollectionEquality().hash(_this.tasks),const DeepCollectionEquality().hash(_this.habits),const DeepCollectionEquality().hash(_this.countdowns),const DeepCollectionEquality().hash(_this.completed),_this.counts);
}

@override
String toString() {
  final _this = this as TodaySummaryEntity;
  return 'TodaySummaryEntity(date: ${_this.date}, overdue: ${_this.overdue}, events: ${_this.events}, tasks: ${_this.tasks}, habits: ${_this.habits}, countdowns: ${_this.countdowns}, completed: ${_this.completed}, counts: ${_this.counts})';
}


}

/// @nodoc
abstract mixin class $TodaySummaryEntityCopyWith<$Res>  {
  factory $TodaySummaryEntityCopyWith(TodaySummaryEntity value, $Res Function(TodaySummaryEntity) _then) = _$TodaySummaryEntityCopyWithImpl;
@useResult
$Res call({
 String date, List<EventEntity> overdue, List<EventEntity> events, List<EventEntity> tasks, List<HabitEntity> habits, List<CountdownEntity> countdowns, List<EventEntity> completed, TodayCountsEntity counts
});


$TodayCountsEntityCopyWith<$Res> get counts;

}
/// @nodoc
class _$TodaySummaryEntityCopyWithImpl<$Res>
    implements $TodaySummaryEntityCopyWith<$Res> {
  _$TodaySummaryEntityCopyWithImpl(this._self, this._then);

  final TodaySummaryEntity _self;
  final $Res Function(TodaySummaryEntity) _then;

/// Create a copy of TodaySummaryEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? overdue = null,Object? events = null,Object? tasks = null,Object? habits = null,Object? countdowns = null,Object? completed = null,Object? counts = null,}) {
  return _then(TodaySummaryEntity(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,overdue: null == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as List<EventEntity>,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<EventEntity>,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<EventEntity>,habits: null == habits ? _self.habits : habits // ignore: cast_nullable_to_non_nullable
as List<HabitEntity>,countdowns: null == countdowns ? _self.countdowns : countdowns // ignore: cast_nullable_to_non_nullable
as List<CountdownEntity>,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as List<EventEntity>,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as TodayCountsEntity,
  ));
}
/// Create a copy of TodaySummaryEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayCountsEntityCopyWith<$Res> get counts {
  
  return $TodayCountsEntityCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}


/// Adds pattern-matching-related methods to [TodaySummaryEntity].
extension TodaySummaryEntityPatterns on TodaySummaryEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodaySummaryEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodaySummaryEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodaySummaryEntity value)  $default,){
final _that = this;
switch (_that) {
case _TodaySummaryEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodaySummaryEntity value)?  $default,){
final _that = this;
switch (_that) {
case _TodaySummaryEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  List<EventEntity> overdue,  List<EventEntity> events,  List<EventEntity> tasks,  List<HabitEntity> habits,  List<CountdownEntity> countdowns,  List<EventEntity> completed,  TodayCountsEntity counts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodaySummaryEntity() when $default != null:
return $default(_that.date,_that.overdue,_that.events,_that.tasks,_that.habits,_that.countdowns,_that.completed,_that.counts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  List<EventEntity> overdue,  List<EventEntity> events,  List<EventEntity> tasks,  List<HabitEntity> habits,  List<CountdownEntity> countdowns,  List<EventEntity> completed,  TodayCountsEntity counts)  $default,) {final _that = this;
switch (_that) {
case _TodaySummaryEntity():
return $default(_that.date,_that.overdue,_that.events,_that.tasks,_that.habits,_that.countdowns,_that.completed,_that.counts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  List<EventEntity> overdue,  List<EventEntity> events,  List<EventEntity> tasks,  List<HabitEntity> habits,  List<CountdownEntity> countdowns,  List<EventEntity> completed,  TodayCountsEntity counts)?  $default,) {final _that = this;
switch (_that) {
case _TodaySummaryEntity() when $default != null:
return $default(_that.date,_that.overdue,_that.events,_that.tasks,_that.habits,_that.countdowns,_that.completed,_that.counts);case _:
  return null;

}
}

}

/// @nodoc


class _TodaySummaryEntity implements TodaySummaryEntity {
  const _TodaySummaryEntity({required this.date,  List<EventEntity> overdue = const [],  List<EventEntity> events = const [],  List<EventEntity> tasks = const [],  List<HabitEntity> habits = const [],  List<CountdownEntity> countdowns = const [],  List<EventEntity> completed = const [], this.counts = const TodayCountsEntity()}): _overdue = overdue,_events = events,_tasks = tasks,_habits = habits,_countdowns = countdowns,_completed = completed;
  

@override final  String date;
 final  List<EventEntity> _overdue;
@override@JsonKey() List<EventEntity> get overdue {
  if (_overdue is EqualUnmodifiableListView) return _overdue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_overdue);
}

 final  List<EventEntity> _events;
@override@JsonKey() List<EventEntity> get events {
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_events);
}

 final  List<EventEntity> _tasks;
@override@JsonKey() List<EventEntity> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}

 final  List<HabitEntity> _habits;
@override@JsonKey() List<HabitEntity> get habits {
  if (_habits is EqualUnmodifiableListView) return _habits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habits);
}

 final  List<CountdownEntity> _countdowns;
@override@JsonKey() List<CountdownEntity> get countdowns {
  if (_countdowns is EqualUnmodifiableListView) return _countdowns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_countdowns);
}

 final  List<EventEntity> _completed;
@override@JsonKey() List<EventEntity> get completed {
  if (_completed is EqualUnmodifiableListView) return _completed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_completed);
}

@override@JsonKey() final  TodayCountsEntity counts;

/// Create a copy of TodaySummaryEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodaySummaryEntityCopyWith<_TodaySummaryEntity> get copyWith => __$TodaySummaryEntityCopyWithImpl<_TodaySummaryEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodaySummaryEntity&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.overdue, _overdue)&&const DeepCollectionEquality().equals(other.events, _events)&&const DeepCollectionEquality().equals(other.tasks, _tasks)&&const DeepCollectionEquality().equals(other.habits, _habits)&&const DeepCollectionEquality().equals(other.countdowns, _countdowns)&&const DeepCollectionEquality().equals(other.completed, _completed)&&(identical(other.counts, counts) || other.counts == counts));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,const DeepCollectionEquality().hash(_overdue),const DeepCollectionEquality().hash(_events),const DeepCollectionEquality().hash(_tasks),const DeepCollectionEquality().hash(_habits),const DeepCollectionEquality().hash(_countdowns),const DeepCollectionEquality().hash(_completed),counts);
}

@override
String toString() {
    return 'TodaySummaryEntity(date: $date, overdue: $overdue, events: $events, tasks: $tasks, habits: $habits, countdowns: $countdowns, completed: $completed, counts: $counts)';
}


}

/// @nodoc
abstract mixin class _$TodaySummaryEntityCopyWith<$Res> implements $TodaySummaryEntityCopyWith<$Res> {
  factory _$TodaySummaryEntityCopyWith(_TodaySummaryEntity value, $Res Function(_TodaySummaryEntity) _then) = __$TodaySummaryEntityCopyWithImpl;
@override @useResult
$Res call({
 String date, List<EventEntity> overdue, List<EventEntity> events, List<EventEntity> tasks, List<HabitEntity> habits, List<CountdownEntity> countdowns, List<EventEntity> completed, TodayCountsEntity counts
});


@override $TodayCountsEntityCopyWith<$Res> get counts;

}
/// @nodoc
class __$TodaySummaryEntityCopyWithImpl<$Res>
    implements _$TodaySummaryEntityCopyWith<$Res> {
  __$TodaySummaryEntityCopyWithImpl(this._self, this._then);

  final _TodaySummaryEntity _self;
  final $Res Function(_TodaySummaryEntity) _then;

/// Create a copy of TodaySummaryEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? overdue = null,Object? events = null,Object? tasks = null,Object? habits = null,Object? countdowns = null,Object? completed = null,Object? counts = null,}) {
  return _then(_TodaySummaryEntity(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,overdue: null == overdue ? _self._overdue : overdue // ignore: cast_nullable_to_non_nullable
as List<EventEntity>,events: null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<EventEntity>,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<EventEntity>,habits: null == habits ? _self._habits : habits // ignore: cast_nullable_to_non_nullable
as List<HabitEntity>,countdowns: null == countdowns ? _self._countdowns : countdowns // ignore: cast_nullable_to_non_nullable
as List<CountdownEntity>,completed: null == completed ? _self._completed : completed // ignore: cast_nullable_to_non_nullable
as List<EventEntity>,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as TodayCountsEntity,
  ));
}

/// Create a copy of TodaySummaryEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayCountsEntityCopyWith<$Res> get counts {
  
  return $TodayCountsEntityCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}

// dart format on
