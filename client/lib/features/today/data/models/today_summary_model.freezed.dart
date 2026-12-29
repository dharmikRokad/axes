// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'today_summary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TodayCountsModel {

 int get overdue; int get events; int get tasks; int get habits; int get countdowns; int get completed; int get activeTotal;
/// Create a copy of TodayCountsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodayCountsModelCopyWith<TodayCountsModel> get copyWith => _$TodayCountsModelCopyWithImpl<TodayCountsModel>(this as TodayCountsModel, _$identity);

  /// Serializes this TodayCountsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TodayCountsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodayCountsModel&&(identical(other.overdue, _this.overdue) || other.overdue == _this.overdue)&&(identical(other.events, _this.events) || other.events == _this.events)&&(identical(other.tasks, _this.tasks) || other.tasks == _this.tasks)&&(identical(other.habits, _this.habits) || other.habits == _this.habits)&&(identical(other.countdowns, _this.countdowns) || other.countdowns == _this.countdowns)&&(identical(other.completed, _this.completed) || other.completed == _this.completed)&&(identical(other.activeTotal, _this.activeTotal) || other.activeTotal == _this.activeTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TodayCountsModel;
  return Object.hash(runtimeType,_this.overdue,_this.events,_this.tasks,_this.habits,_this.countdowns,_this.completed,_this.activeTotal);
}

@override
String toString() {
  final _this = this as TodayCountsModel;
  return 'TodayCountsModel(overdue: ${_this.overdue}, events: ${_this.events}, tasks: ${_this.tasks}, habits: ${_this.habits}, countdowns: ${_this.countdowns}, completed: ${_this.completed}, activeTotal: ${_this.activeTotal})';
}


}

/// @nodoc
abstract mixin class $TodayCountsModelCopyWith<$Res>  {
  factory $TodayCountsModelCopyWith(TodayCountsModel value, $Res Function(TodayCountsModel) _then) = _$TodayCountsModelCopyWithImpl;
@useResult
$Res call({
 int overdue, int events, int tasks, int habits, int countdowns, int completed, int activeTotal
});




}
/// @nodoc
class _$TodayCountsModelCopyWithImpl<$Res>
    implements $TodayCountsModelCopyWith<$Res> {
  _$TodayCountsModelCopyWithImpl(this._self, this._then);

  final TodayCountsModel _self;
  final $Res Function(TodayCountsModel) _then;

/// Create a copy of TodayCountsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? overdue = null,Object? events = null,Object? tasks = null,Object? habits = null,Object? countdowns = null,Object? completed = null,Object? activeTotal = null,}) {
  return _then(TodayCountsModel(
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


/// Adds pattern-matching-related methods to [TodayCountsModel].
extension TodayCountsModelPatterns on TodayCountsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodayCountsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodayCountsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodayCountsModel value)  $default,){
final _that = this;
switch (_that) {
case _TodayCountsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodayCountsModel value)?  $default,){
final _that = this;
switch (_that) {
case _TodayCountsModel() when $default != null:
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
case _TodayCountsModel() when $default != null:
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
case _TodayCountsModel():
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
case _TodayCountsModel() when $default != null:
return $default(_that.overdue,_that.events,_that.tasks,_that.habits,_that.countdowns,_that.completed,_that.activeTotal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TodayCountsModel extends TodayCountsModel {
  const _TodayCountsModel({this.overdue = 0, this.events = 0, this.tasks = 0, this.habits = 0, this.countdowns = 0, this.completed = 0, this.activeTotal = 0}): super._();
  factory _TodayCountsModel.fromJson(Map<String, dynamic> json) => _$TodayCountsModelFromJson(json);

@override@JsonKey() final  int overdue;
@override@JsonKey() final  int events;
@override@JsonKey() final  int tasks;
@override@JsonKey() final  int habits;
@override@JsonKey() final  int countdowns;
@override@JsonKey() final  int completed;
@override@JsonKey() final  int activeTotal;

/// Create a copy of TodayCountsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodayCountsModelCopyWith<_TodayCountsModel> get copyWith => __$TodayCountsModelCopyWithImpl<_TodayCountsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TodayCountsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodayCountsModel&&(identical(other.overdue, overdue) || other.overdue == overdue)&&(identical(other.events, events) || other.events == events)&&(identical(other.tasks, tasks) || other.tasks == tasks)&&(identical(other.habits, habits) || other.habits == habits)&&(identical(other.countdowns, countdowns) || other.countdowns == countdowns)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.activeTotal, activeTotal) || other.activeTotal == activeTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,overdue,events,tasks,habits,countdowns,completed,activeTotal);
}

@override
String toString() {
    return 'TodayCountsModel(overdue: $overdue, events: $events, tasks: $tasks, habits: $habits, countdowns: $countdowns, completed: $completed, activeTotal: $activeTotal)';
}


}

/// @nodoc
abstract mixin class _$TodayCountsModelCopyWith<$Res> implements $TodayCountsModelCopyWith<$Res> {
  factory _$TodayCountsModelCopyWith(_TodayCountsModel value, $Res Function(_TodayCountsModel) _then) = __$TodayCountsModelCopyWithImpl;
@override @useResult
$Res call({
 int overdue, int events, int tasks, int habits, int countdowns, int completed, int activeTotal
});




}
/// @nodoc
class __$TodayCountsModelCopyWithImpl<$Res>
    implements _$TodayCountsModelCopyWith<$Res> {
  __$TodayCountsModelCopyWithImpl(this._self, this._then);

  final _TodayCountsModel _self;
  final $Res Function(_TodayCountsModel) _then;

/// Create a copy of TodayCountsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? overdue = null,Object? events = null,Object? tasks = null,Object? habits = null,Object? countdowns = null,Object? completed = null,Object? activeTotal = null,}) {
  return _then(_TodayCountsModel(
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
mixin _$TodaySummaryModel {

 String get date; List<EventModel> get overdue; List<EventModel> get events; List<EventModel> get tasks; List<HabitModel> get habits; List<CountdownModel> get countdowns; List<EventModel> get completed; TodayCountsModel get counts;
/// Create a copy of TodaySummaryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodaySummaryModelCopyWith<TodaySummaryModel> get copyWith => _$TodaySummaryModelCopyWithImpl<TodaySummaryModel>(this as TodaySummaryModel, _$identity);

  /// Serializes this TodaySummaryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TodaySummaryModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodaySummaryModel&&(identical(other.date, _this.date) || other.date == _this.date)&&const DeepCollectionEquality().equals(other.overdue, _this.overdue)&&const DeepCollectionEquality().equals(other.events, _this.events)&&const DeepCollectionEquality().equals(other.tasks, _this.tasks)&&const DeepCollectionEquality().equals(other.habits, _this.habits)&&const DeepCollectionEquality().equals(other.countdowns, _this.countdowns)&&const DeepCollectionEquality().equals(other.completed, _this.completed)&&(identical(other.counts, _this.counts) || other.counts == _this.counts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TodaySummaryModel;
  return Object.hash(runtimeType,_this.date,const DeepCollectionEquality().hash(_this.overdue),const DeepCollectionEquality().hash(_this.events),const DeepCollectionEquality().hash(_this.tasks),const DeepCollectionEquality().hash(_this.habits),const DeepCollectionEquality().hash(_this.countdowns),const DeepCollectionEquality().hash(_this.completed),_this.counts);
}

@override
String toString() {
  final _this = this as TodaySummaryModel;
  return 'TodaySummaryModel(date: ${_this.date}, overdue: ${_this.overdue}, events: ${_this.events}, tasks: ${_this.tasks}, habits: ${_this.habits}, countdowns: ${_this.countdowns}, completed: ${_this.completed}, counts: ${_this.counts})';
}


}

/// @nodoc
abstract mixin class $TodaySummaryModelCopyWith<$Res>  {
  factory $TodaySummaryModelCopyWith(TodaySummaryModel value, $Res Function(TodaySummaryModel) _then) = _$TodaySummaryModelCopyWithImpl;
@useResult
$Res call({
 String date, List<EventModel> overdue, List<EventModel> events, List<EventModel> tasks, List<HabitModel> habits, List<CountdownModel> countdowns, List<EventModel> completed, TodayCountsModel counts
});


$TodayCountsModelCopyWith<$Res> get counts;

}
/// @nodoc
class _$TodaySummaryModelCopyWithImpl<$Res>
    implements $TodaySummaryModelCopyWith<$Res> {
  _$TodaySummaryModelCopyWithImpl(this._self, this._then);

  final TodaySummaryModel _self;
  final $Res Function(TodaySummaryModel) _then;

/// Create a copy of TodaySummaryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? overdue = null,Object? events = null,Object? tasks = null,Object? habits = null,Object? countdowns = null,Object? completed = null,Object? counts = null,}) {
  return _then(TodaySummaryModel(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,overdue: null == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as List<EventModel>,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<EventModel>,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<EventModel>,habits: null == habits ? _self.habits : habits // ignore: cast_nullable_to_non_nullable
as List<HabitModel>,countdowns: null == countdowns ? _self.countdowns : countdowns // ignore: cast_nullable_to_non_nullable
as List<CountdownModel>,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as List<EventModel>,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as TodayCountsModel,
  ));
}
/// Create a copy of TodaySummaryModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayCountsModelCopyWith<$Res> get counts {
  
  return $TodayCountsModelCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}


/// Adds pattern-matching-related methods to [TodaySummaryModel].
extension TodaySummaryModelPatterns on TodaySummaryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodaySummaryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodaySummaryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodaySummaryModel value)  $default,){
final _that = this;
switch (_that) {
case _TodaySummaryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodaySummaryModel value)?  $default,){
final _that = this;
switch (_that) {
case _TodaySummaryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  List<EventModel> overdue,  List<EventModel> events,  List<EventModel> tasks,  List<HabitModel> habits,  List<CountdownModel> countdowns,  List<EventModel> completed,  TodayCountsModel counts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodaySummaryModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  List<EventModel> overdue,  List<EventModel> events,  List<EventModel> tasks,  List<HabitModel> habits,  List<CountdownModel> countdowns,  List<EventModel> completed,  TodayCountsModel counts)  $default,) {final _that = this;
switch (_that) {
case _TodaySummaryModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  List<EventModel> overdue,  List<EventModel> events,  List<EventModel> tasks,  List<HabitModel> habits,  List<CountdownModel> countdowns,  List<EventModel> completed,  TodayCountsModel counts)?  $default,) {final _that = this;
switch (_that) {
case _TodaySummaryModel() when $default != null:
return $default(_that.date,_that.overdue,_that.events,_that.tasks,_that.habits,_that.countdowns,_that.completed,_that.counts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TodaySummaryModel extends TodaySummaryModel {
  const _TodaySummaryModel({required this.date,  List<EventModel> overdue = const [],  List<EventModel> events = const [],  List<EventModel> tasks = const [],  List<HabitModel> habits = const [],  List<CountdownModel> countdowns = const [],  List<EventModel> completed = const [], this.counts = const TodayCountsModel()}): _overdue = overdue,_events = events,_tasks = tasks,_habits = habits,_countdowns = countdowns,_completed = completed,super._();
  factory _TodaySummaryModel.fromJson(Map<String, dynamic> json) => _$TodaySummaryModelFromJson(json);

@override final  String date;
 final  List<EventModel> _overdue;
@override@JsonKey() List<EventModel> get overdue {
  if (_overdue is EqualUnmodifiableListView) return _overdue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_overdue);
}

 final  List<EventModel> _events;
@override@JsonKey() List<EventModel> get events {
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_events);
}

 final  List<EventModel> _tasks;
@override@JsonKey() List<EventModel> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}

 final  List<HabitModel> _habits;
@override@JsonKey() List<HabitModel> get habits {
  if (_habits is EqualUnmodifiableListView) return _habits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habits);
}

 final  List<CountdownModel> _countdowns;
@override@JsonKey() List<CountdownModel> get countdowns {
  if (_countdowns is EqualUnmodifiableListView) return _countdowns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_countdowns);
}

 final  List<EventModel> _completed;
@override@JsonKey() List<EventModel> get completed {
  if (_completed is EqualUnmodifiableListView) return _completed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_completed);
}

@override@JsonKey() final  TodayCountsModel counts;

/// Create a copy of TodaySummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodaySummaryModelCopyWith<_TodaySummaryModel> get copyWith => __$TodaySummaryModelCopyWithImpl<_TodaySummaryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TodaySummaryModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodaySummaryModel&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.overdue, _overdue)&&const DeepCollectionEquality().equals(other.events, _events)&&const DeepCollectionEquality().equals(other.tasks, _tasks)&&const DeepCollectionEquality().equals(other.habits, _habits)&&const DeepCollectionEquality().equals(other.countdowns, _countdowns)&&const DeepCollectionEquality().equals(other.completed, _completed)&&(identical(other.counts, counts) || other.counts == counts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,const DeepCollectionEquality().hash(_overdue),const DeepCollectionEquality().hash(_events),const DeepCollectionEquality().hash(_tasks),const DeepCollectionEquality().hash(_habits),const DeepCollectionEquality().hash(_countdowns),const DeepCollectionEquality().hash(_completed),counts);
}

@override
String toString() {
    return 'TodaySummaryModel(date: $date, overdue: $overdue, events: $events, tasks: $tasks, habits: $habits, countdowns: $countdowns, completed: $completed, counts: $counts)';
}


}

/// @nodoc
abstract mixin class _$TodaySummaryModelCopyWith<$Res> implements $TodaySummaryModelCopyWith<$Res> {
  factory _$TodaySummaryModelCopyWith(_TodaySummaryModel value, $Res Function(_TodaySummaryModel) _then) = __$TodaySummaryModelCopyWithImpl;
@override @useResult
$Res call({
 String date, List<EventModel> overdue, List<EventModel> events, List<EventModel> tasks, List<HabitModel> habits, List<CountdownModel> countdowns, List<EventModel> completed, TodayCountsModel counts
});


@override $TodayCountsModelCopyWith<$Res> get counts;

}
/// @nodoc
class __$TodaySummaryModelCopyWithImpl<$Res>
    implements _$TodaySummaryModelCopyWith<$Res> {
  __$TodaySummaryModelCopyWithImpl(this._self, this._then);

  final _TodaySummaryModel _self;
  final $Res Function(_TodaySummaryModel) _then;

/// Create a copy of TodaySummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? overdue = null,Object? events = null,Object? tasks = null,Object? habits = null,Object? countdowns = null,Object? completed = null,Object? counts = null,}) {
  return _then(_TodaySummaryModel(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,overdue: null == overdue ? _self._overdue : overdue // ignore: cast_nullable_to_non_nullable
as List<EventModel>,events: null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<EventModel>,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<EventModel>,habits: null == habits ? _self._habits : habits // ignore: cast_nullable_to_non_nullable
as List<HabitModel>,countdowns: null == countdowns ? _self._countdowns : countdowns // ignore: cast_nullable_to_non_nullable
as List<CountdownModel>,completed: null == completed ? _self._completed : completed // ignore: cast_nullable_to_non_nullable
as List<EventModel>,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as TodayCountsModel,
  ));
}

/// Create a copy of TodaySummaryModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayCountsModelCopyWith<$Res> get counts {
  
  return $TodayCountsModelCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}

// dart format on
