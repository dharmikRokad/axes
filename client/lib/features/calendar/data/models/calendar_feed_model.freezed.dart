// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calendar_feed_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HabitOccurrenceModel {

 String get id; String get habitId; String get name; String get dateKey; DateTime get scheduledDateTime; String get icon; String get color; String get section; String? get reminderTime; bool get allDay; bool get completed; double get value; HabitGoalModel get goal;
/// Create a copy of HabitOccurrenceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitOccurrenceModelCopyWith<HabitOccurrenceModel> get copyWith => _$HabitOccurrenceModelCopyWithImpl<HabitOccurrenceModel>(this as HabitOccurrenceModel, _$identity);

  /// Serializes this HabitOccurrenceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HabitOccurrenceModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitOccurrenceModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.habitId, _this.habitId) || other.habitId == _this.habitId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.dateKey, _this.dateKey) || other.dateKey == _this.dateKey)&&(identical(other.scheduledDateTime, _this.scheduledDateTime) || other.scheduledDateTime == _this.scheduledDateTime)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.section, _this.section) || other.section == _this.section)&&(identical(other.reminderTime, _this.reminderTime) || other.reminderTime == _this.reminderTime)&&(identical(other.allDay, _this.allDay) || other.allDay == _this.allDay)&&(identical(other.completed, _this.completed) || other.completed == _this.completed)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.goal, _this.goal) || other.goal == _this.goal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HabitOccurrenceModel;
  return Object.hash(runtimeType,_this.id,_this.habitId,_this.name,_this.dateKey,_this.scheduledDateTime,_this.icon,_this.color,_this.section,_this.reminderTime,_this.allDay,_this.completed,_this.value,_this.goal);
}

@override
String toString() {
  final _this = this as HabitOccurrenceModel;
  return 'HabitOccurrenceModel(id: ${_this.id}, habitId: ${_this.habitId}, name: ${_this.name}, dateKey: ${_this.dateKey}, scheduledDateTime: ${_this.scheduledDateTime}, icon: ${_this.icon}, color: ${_this.color}, section: ${_this.section}, reminderTime: ${_this.reminderTime}, allDay: ${_this.allDay}, completed: ${_this.completed}, value: ${_this.value}, goal: ${_this.goal})';
}


}

/// @nodoc
abstract mixin class $HabitOccurrenceModelCopyWith<$Res>  {
  factory $HabitOccurrenceModelCopyWith(HabitOccurrenceModel value, $Res Function(HabitOccurrenceModel) _then) = _$HabitOccurrenceModelCopyWithImpl;
@useResult
$Res call({
 String id, String habitId, String name, String dateKey, DateTime scheduledDateTime, String icon, String color, String section, String? reminderTime, bool allDay, bool completed, double value, HabitGoalModel goal
});


$HabitGoalModelCopyWith<$Res> get goal;

}
/// @nodoc
class _$HabitOccurrenceModelCopyWithImpl<$Res>
    implements $HabitOccurrenceModelCopyWith<$Res> {
  _$HabitOccurrenceModelCopyWithImpl(this._self, this._then);

  final HabitOccurrenceModel _self;
  final $Res Function(HabitOccurrenceModel) _then;

/// Create a copy of HabitOccurrenceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? habitId = null,Object? name = null,Object? dateKey = null,Object? scheduledDateTime = null,Object? icon = null,Object? color = null,Object? section = null,Object? reminderTime = freezed,Object? allDay = null,Object? completed = null,Object? value = null,Object? goal = null,}) {
  return _then(HabitOccurrenceModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dateKey: null == dateKey ? _self.dateKey : dateKey // ignore: cast_nullable_to_non_nullable
as String,scheduledDateTime: null == scheduledDateTime ? _self.scheduledDateTime : scheduledDateTime // ignore: cast_nullable_to_non_nullable
as DateTime,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String,reminderTime: freezed == reminderTime ? _self.reminderTime : reminderTime // ignore: cast_nullable_to_non_nullable
as String?,allDay: null == allDay ? _self.allDay : allDay // ignore: cast_nullable_to_non_nullable
as bool,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as HabitGoalModel,
  ));
}
/// Create a copy of HabitOccurrenceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitGoalModelCopyWith<$Res> get goal {
  
  return $HabitGoalModelCopyWith<$Res>(_self.goal, (value) {
    return _then(_self.copyWith(goal: value));
  });
}
}


/// Adds pattern-matching-related methods to [HabitOccurrenceModel].
extension HabitOccurrenceModelPatterns on HabitOccurrenceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitOccurrenceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitOccurrenceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitOccurrenceModel value)  $default,){
final _that = this;
switch (_that) {
case _HabitOccurrenceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitOccurrenceModel value)?  $default,){
final _that = this;
switch (_that) {
case _HabitOccurrenceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String habitId,  String name,  String dateKey,  DateTime scheduledDateTime,  String icon,  String color,  String section,  String? reminderTime,  bool allDay,  bool completed,  double value,  HabitGoalModel goal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitOccurrenceModel() when $default != null:
return $default(_that.id,_that.habitId,_that.name,_that.dateKey,_that.scheduledDateTime,_that.icon,_that.color,_that.section,_that.reminderTime,_that.allDay,_that.completed,_that.value,_that.goal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String habitId,  String name,  String dateKey,  DateTime scheduledDateTime,  String icon,  String color,  String section,  String? reminderTime,  bool allDay,  bool completed,  double value,  HabitGoalModel goal)  $default,) {final _that = this;
switch (_that) {
case _HabitOccurrenceModel():
return $default(_that.id,_that.habitId,_that.name,_that.dateKey,_that.scheduledDateTime,_that.icon,_that.color,_that.section,_that.reminderTime,_that.allDay,_that.completed,_that.value,_that.goal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String habitId,  String name,  String dateKey,  DateTime scheduledDateTime,  String icon,  String color,  String section,  String? reminderTime,  bool allDay,  bool completed,  double value,  HabitGoalModel goal)?  $default,) {final _that = this;
switch (_that) {
case _HabitOccurrenceModel() when $default != null:
return $default(_that.id,_that.habitId,_that.name,_that.dateKey,_that.scheduledDateTime,_that.icon,_that.color,_that.section,_that.reminderTime,_that.allDay,_that.completed,_that.value,_that.goal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HabitOccurrenceModel extends HabitOccurrenceModel {
  const _HabitOccurrenceModel({required this.id, required this.habitId, required this.name, required this.dateKey, required this.scheduledDateTime, this.icon = 'check', this.color = '#3B82F6', this.section = 'Others', this.reminderTime, this.allDay = true, this.completed = false, this.value = 0, this.goal = const HabitGoalModel()}): super._();
  factory _HabitOccurrenceModel.fromJson(Map<String, dynamic> json) => _$HabitOccurrenceModelFromJson(json);

@override final  String id;
@override final  String habitId;
@override final  String name;
@override final  String dateKey;
@override final  DateTime scheduledDateTime;
@override@JsonKey() final  String icon;
@override@JsonKey() final  String color;
@override@JsonKey() final  String section;
@override final  String? reminderTime;
@override@JsonKey() final  bool allDay;
@override@JsonKey() final  bool completed;
@override@JsonKey() final  double value;
@override@JsonKey() final  HabitGoalModel goal;

/// Create a copy of HabitOccurrenceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitOccurrenceModelCopyWith<_HabitOccurrenceModel> get copyWith => __$HabitOccurrenceModelCopyWithImpl<_HabitOccurrenceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitOccurrenceModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitOccurrenceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.name, name) || other.name == name)&&(identical(other.dateKey, dateKey) || other.dateKey == dateKey)&&(identical(other.scheduledDateTime, scheduledDateTime) || other.scheduledDateTime == scheduledDateTime)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.section, section) || other.section == section)&&(identical(other.reminderTime, reminderTime) || other.reminderTime == reminderTime)&&(identical(other.allDay, allDay) || other.allDay == allDay)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.value, value) || other.value == value)&&(identical(other.goal, goal) || other.goal == goal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,habitId,name,dateKey,scheduledDateTime,icon,color,section,reminderTime,allDay,completed,value,goal);
}

@override
String toString() {
    return 'HabitOccurrenceModel(id: $id, habitId: $habitId, name: $name, dateKey: $dateKey, scheduledDateTime: $scheduledDateTime, icon: $icon, color: $color, section: $section, reminderTime: $reminderTime, allDay: $allDay, completed: $completed, value: $value, goal: $goal)';
}


}

/// @nodoc
abstract mixin class _$HabitOccurrenceModelCopyWith<$Res> implements $HabitOccurrenceModelCopyWith<$Res> {
  factory _$HabitOccurrenceModelCopyWith(_HabitOccurrenceModel value, $Res Function(_HabitOccurrenceModel) _then) = __$HabitOccurrenceModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String habitId, String name, String dateKey, DateTime scheduledDateTime, String icon, String color, String section, String? reminderTime, bool allDay, bool completed, double value, HabitGoalModel goal
});


@override $HabitGoalModelCopyWith<$Res> get goal;

}
/// @nodoc
class __$HabitOccurrenceModelCopyWithImpl<$Res>
    implements _$HabitOccurrenceModelCopyWith<$Res> {
  __$HabitOccurrenceModelCopyWithImpl(this._self, this._then);

  final _HabitOccurrenceModel _self;
  final $Res Function(_HabitOccurrenceModel) _then;

/// Create a copy of HabitOccurrenceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? habitId = null,Object? name = null,Object? dateKey = null,Object? scheduledDateTime = null,Object? icon = null,Object? color = null,Object? section = null,Object? reminderTime = freezed,Object? allDay = null,Object? completed = null,Object? value = null,Object? goal = null,}) {
  return _then(_HabitOccurrenceModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dateKey: null == dateKey ? _self.dateKey : dateKey // ignore: cast_nullable_to_non_nullable
as String,scheduledDateTime: null == scheduledDateTime ? _self.scheduledDateTime : scheduledDateTime // ignore: cast_nullable_to_non_nullable
as DateTime,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String,reminderTime: freezed == reminderTime ? _self.reminderTime : reminderTime // ignore: cast_nullable_to_non_nullable
as String?,allDay: null == allDay ? _self.allDay : allDay // ignore: cast_nullable_to_non_nullable
as bool,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as HabitGoalModel,
  ));
}

/// Create a copy of HabitOccurrenceModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitGoalModelCopyWith<$Res> get goal {
  
  return $HabitGoalModelCopyWith<$Res>(_self.goal, (value) {
    return _then(_self.copyWith(goal: value));
  });
}
}


/// @nodoc
mixin _$CountdownOccurrenceModel {

 String get id; String get countdownId; String get name; String get dateKey; DateTime get scheduledDateTime; String get icon; String get color; CountdownType get type; TimerMode get timerMode; bool get allDay; int? get ageYears;
/// Create a copy of CountdownOccurrenceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountdownOccurrenceModelCopyWith<CountdownOccurrenceModel> get copyWith => _$CountdownOccurrenceModelCopyWithImpl<CountdownOccurrenceModel>(this as CountdownOccurrenceModel, _$identity);

  /// Serializes this CountdownOccurrenceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CountdownOccurrenceModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CountdownOccurrenceModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.countdownId, _this.countdownId) || other.countdownId == _this.countdownId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.dateKey, _this.dateKey) || other.dateKey == _this.dateKey)&&(identical(other.scheduledDateTime, _this.scheduledDateTime) || other.scheduledDateTime == _this.scheduledDateTime)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.timerMode, _this.timerMode) || other.timerMode == _this.timerMode)&&(identical(other.allDay, _this.allDay) || other.allDay == _this.allDay)&&(identical(other.ageYears, _this.ageYears) || other.ageYears == _this.ageYears));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CountdownOccurrenceModel;
  return Object.hash(runtimeType,_this.id,_this.countdownId,_this.name,_this.dateKey,_this.scheduledDateTime,_this.icon,_this.color,_this.type,_this.timerMode,_this.allDay,_this.ageYears);
}

@override
String toString() {
  final _this = this as CountdownOccurrenceModel;
  return 'CountdownOccurrenceModel(id: ${_this.id}, countdownId: ${_this.countdownId}, name: ${_this.name}, dateKey: ${_this.dateKey}, scheduledDateTime: ${_this.scheduledDateTime}, icon: ${_this.icon}, color: ${_this.color}, type: ${_this.type}, timerMode: ${_this.timerMode}, allDay: ${_this.allDay}, ageYears: ${_this.ageYears})';
}


}

/// @nodoc
abstract mixin class $CountdownOccurrenceModelCopyWith<$Res>  {
  factory $CountdownOccurrenceModelCopyWith(CountdownOccurrenceModel value, $Res Function(CountdownOccurrenceModel) _then) = _$CountdownOccurrenceModelCopyWithImpl;
@useResult
$Res call({
 String id, String countdownId, String name, String dateKey, DateTime scheduledDateTime, String icon, String color, CountdownType type, TimerMode timerMode, bool allDay, int? ageYears
});




}
/// @nodoc
class _$CountdownOccurrenceModelCopyWithImpl<$Res>
    implements $CountdownOccurrenceModelCopyWith<$Res> {
  _$CountdownOccurrenceModelCopyWithImpl(this._self, this._then);

  final CountdownOccurrenceModel _self;
  final $Res Function(CountdownOccurrenceModel) _then;

/// Create a copy of CountdownOccurrenceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? countdownId = null,Object? name = null,Object? dateKey = null,Object? scheduledDateTime = null,Object? icon = null,Object? color = null,Object? type = null,Object? timerMode = null,Object? allDay = null,Object? ageYears = freezed,}) {
  return _then(CountdownOccurrenceModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,countdownId: null == countdownId ? _self.countdownId : countdownId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dateKey: null == dateKey ? _self.dateKey : dateKey // ignore: cast_nullable_to_non_nullable
as String,scheduledDateTime: null == scheduledDateTime ? _self.scheduledDateTime : scheduledDateTime // ignore: cast_nullable_to_non_nullable
as DateTime,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CountdownType,timerMode: null == timerMode ? _self.timerMode : timerMode // ignore: cast_nullable_to_non_nullable
as TimerMode,allDay: null == allDay ? _self.allDay : allDay // ignore: cast_nullable_to_non_nullable
as bool,ageYears: freezed == ageYears ? _self.ageYears : ageYears // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CountdownOccurrenceModel].
extension CountdownOccurrenceModelPatterns on CountdownOccurrenceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CountdownOccurrenceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CountdownOccurrenceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CountdownOccurrenceModel value)  $default,){
final _that = this;
switch (_that) {
case _CountdownOccurrenceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CountdownOccurrenceModel value)?  $default,){
final _that = this;
switch (_that) {
case _CountdownOccurrenceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String countdownId,  String name,  String dateKey,  DateTime scheduledDateTime,  String icon,  String color,  CountdownType type,  TimerMode timerMode,  bool allDay,  int? ageYears)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CountdownOccurrenceModel() when $default != null:
return $default(_that.id,_that.countdownId,_that.name,_that.dateKey,_that.scheduledDateTime,_that.icon,_that.color,_that.type,_that.timerMode,_that.allDay,_that.ageYears);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String countdownId,  String name,  String dateKey,  DateTime scheduledDateTime,  String icon,  String color,  CountdownType type,  TimerMode timerMode,  bool allDay,  int? ageYears)  $default,) {final _that = this;
switch (_that) {
case _CountdownOccurrenceModel():
return $default(_that.id,_that.countdownId,_that.name,_that.dateKey,_that.scheduledDateTime,_that.icon,_that.color,_that.type,_that.timerMode,_that.allDay,_that.ageYears);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String countdownId,  String name,  String dateKey,  DateTime scheduledDateTime,  String icon,  String color,  CountdownType type,  TimerMode timerMode,  bool allDay,  int? ageYears)?  $default,) {final _that = this;
switch (_that) {
case _CountdownOccurrenceModel() when $default != null:
return $default(_that.id,_that.countdownId,_that.name,_that.dateKey,_that.scheduledDateTime,_that.icon,_that.color,_that.type,_that.timerMode,_that.allDay,_that.ageYears);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CountdownOccurrenceModel extends CountdownOccurrenceModel {
  const _CountdownOccurrenceModel({required this.id, required this.countdownId, required this.name, required this.dateKey, required this.scheduledDateTime, this.icon = 'hourglass', this.color = '#3B82F6', this.type = CountdownType.countdown, this.timerMode = TimerMode.countdown, this.allDay = true, this.ageYears}): super._();
  factory _CountdownOccurrenceModel.fromJson(Map<String, dynamic> json) => _$CountdownOccurrenceModelFromJson(json);

@override final  String id;
@override final  String countdownId;
@override final  String name;
@override final  String dateKey;
@override final  DateTime scheduledDateTime;
@override@JsonKey() final  String icon;
@override@JsonKey() final  String color;
@override@JsonKey() final  CountdownType type;
@override@JsonKey() final  TimerMode timerMode;
@override@JsonKey() final  bool allDay;
@override final  int? ageYears;

/// Create a copy of CountdownOccurrenceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CountdownOccurrenceModelCopyWith<_CountdownOccurrenceModel> get copyWith => __$CountdownOccurrenceModelCopyWithImpl<_CountdownOccurrenceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CountdownOccurrenceModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CountdownOccurrenceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.countdownId, countdownId) || other.countdownId == countdownId)&&(identical(other.name, name) || other.name == name)&&(identical(other.dateKey, dateKey) || other.dateKey == dateKey)&&(identical(other.scheduledDateTime, scheduledDateTime) || other.scheduledDateTime == scheduledDateTime)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.type, type) || other.type == type)&&(identical(other.timerMode, timerMode) || other.timerMode == timerMode)&&(identical(other.allDay, allDay) || other.allDay == allDay)&&(identical(other.ageYears, ageYears) || other.ageYears == ageYears));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,countdownId,name,dateKey,scheduledDateTime,icon,color,type,timerMode,allDay,ageYears);
}

@override
String toString() {
    return 'CountdownOccurrenceModel(id: $id, countdownId: $countdownId, name: $name, dateKey: $dateKey, scheduledDateTime: $scheduledDateTime, icon: $icon, color: $color, type: $type, timerMode: $timerMode, allDay: $allDay, ageYears: $ageYears)';
}


}

/// @nodoc
abstract mixin class _$CountdownOccurrenceModelCopyWith<$Res> implements $CountdownOccurrenceModelCopyWith<$Res> {
  factory _$CountdownOccurrenceModelCopyWith(_CountdownOccurrenceModel value, $Res Function(_CountdownOccurrenceModel) _then) = __$CountdownOccurrenceModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String countdownId, String name, String dateKey, DateTime scheduledDateTime, String icon, String color, CountdownType type, TimerMode timerMode, bool allDay, int? ageYears
});




}
/// @nodoc
class __$CountdownOccurrenceModelCopyWithImpl<$Res>
    implements _$CountdownOccurrenceModelCopyWith<$Res> {
  __$CountdownOccurrenceModelCopyWithImpl(this._self, this._then);

  final _CountdownOccurrenceModel _self;
  final $Res Function(_CountdownOccurrenceModel) _then;

/// Create a copy of CountdownOccurrenceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? countdownId = null,Object? name = null,Object? dateKey = null,Object? scheduledDateTime = null,Object? icon = null,Object? color = null,Object? type = null,Object? timerMode = null,Object? allDay = null,Object? ageYears = freezed,}) {
  return _then(_CountdownOccurrenceModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,countdownId: null == countdownId ? _self.countdownId : countdownId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dateKey: null == dateKey ? _self.dateKey : dateKey // ignore: cast_nullable_to_non_nullable
as String,scheduledDateTime: null == scheduledDateTime ? _self.scheduledDateTime : scheduledDateTime // ignore: cast_nullable_to_non_nullable
as DateTime,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CountdownType,timerMode: null == timerMode ? _self.timerMode : timerMode // ignore: cast_nullable_to_non_nullable
as TimerMode,allDay: null == allDay ? _self.allDay : allDay // ignore: cast_nullable_to_non_nullable
as bool,ageYears: freezed == ageYears ? _self.ageYears : ageYears // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$CalendarFeedModel {

 DateTime get from; DateTime get to; List<EventModel> get events; List<HabitOccurrenceModel> get habitOccurrences; List<CountdownOccurrenceModel> get countdownOccurrences;
/// Create a copy of CalendarFeedModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarFeedModelCopyWith<CalendarFeedModel> get copyWith => _$CalendarFeedModelCopyWithImpl<CalendarFeedModel>(this as CalendarFeedModel, _$identity);

  /// Serializes this CalendarFeedModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CalendarFeedModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarFeedModel&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to)&&const DeepCollectionEquality().equals(other.events, _this.events)&&const DeepCollectionEquality().equals(other.habitOccurrences, _this.habitOccurrences)&&const DeepCollectionEquality().equals(other.countdownOccurrences, _this.countdownOccurrences));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CalendarFeedModel;
  return Object.hash(runtimeType,_this.from,_this.to,const DeepCollectionEquality().hash(_this.events),const DeepCollectionEquality().hash(_this.habitOccurrences),const DeepCollectionEquality().hash(_this.countdownOccurrences));
}

@override
String toString() {
  final _this = this as CalendarFeedModel;
  return 'CalendarFeedModel(from: ${_this.from}, to: ${_this.to}, events: ${_this.events}, habitOccurrences: ${_this.habitOccurrences}, countdownOccurrences: ${_this.countdownOccurrences})';
}


}

/// @nodoc
abstract mixin class $CalendarFeedModelCopyWith<$Res>  {
  factory $CalendarFeedModelCopyWith(CalendarFeedModel value, $Res Function(CalendarFeedModel) _then) = _$CalendarFeedModelCopyWithImpl;
@useResult
$Res call({
 DateTime from, DateTime to, List<EventModel> events, List<HabitOccurrenceModel> habitOccurrences, List<CountdownOccurrenceModel> countdownOccurrences
});




}
/// @nodoc
class _$CalendarFeedModelCopyWithImpl<$Res>
    implements $CalendarFeedModelCopyWith<$Res> {
  _$CalendarFeedModelCopyWithImpl(this._self, this._then);

  final CalendarFeedModel _self;
  final $Res Function(CalendarFeedModel) _then;

/// Create a copy of CalendarFeedModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? to = null,Object? events = null,Object? habitOccurrences = null,Object? countdownOccurrences = null,}) {
  return _then(CalendarFeedModel(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<EventModel>,habitOccurrences: null == habitOccurrences ? _self.habitOccurrences : habitOccurrences // ignore: cast_nullable_to_non_nullable
as List<HabitOccurrenceModel>,countdownOccurrences: null == countdownOccurrences ? _self.countdownOccurrences : countdownOccurrences // ignore: cast_nullable_to_non_nullable
as List<CountdownOccurrenceModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarFeedModel].
extension CalendarFeedModelPatterns on CalendarFeedModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarFeedModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarFeedModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarFeedModel value)  $default,){
final _that = this;
switch (_that) {
case _CalendarFeedModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarFeedModel value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarFeedModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime from,  DateTime to,  List<EventModel> events,  List<HabitOccurrenceModel> habitOccurrences,  List<CountdownOccurrenceModel> countdownOccurrences)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarFeedModel() when $default != null:
return $default(_that.from,_that.to,_that.events,_that.habitOccurrences,_that.countdownOccurrences);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime from,  DateTime to,  List<EventModel> events,  List<HabitOccurrenceModel> habitOccurrences,  List<CountdownOccurrenceModel> countdownOccurrences)  $default,) {final _that = this;
switch (_that) {
case _CalendarFeedModel():
return $default(_that.from,_that.to,_that.events,_that.habitOccurrences,_that.countdownOccurrences);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime from,  DateTime to,  List<EventModel> events,  List<HabitOccurrenceModel> habitOccurrences,  List<CountdownOccurrenceModel> countdownOccurrences)?  $default,) {final _that = this;
switch (_that) {
case _CalendarFeedModel() when $default != null:
return $default(_that.from,_that.to,_that.events,_that.habitOccurrences,_that.countdownOccurrences);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalendarFeedModel extends CalendarFeedModel {
  const _CalendarFeedModel({required this.from, required this.to,  List<EventModel> events = const [],  List<HabitOccurrenceModel> habitOccurrences = const [],  List<CountdownOccurrenceModel> countdownOccurrences = const []}): _events = events,_habitOccurrences = habitOccurrences,_countdownOccurrences = countdownOccurrences,super._();
  factory _CalendarFeedModel.fromJson(Map<String, dynamic> json) => _$CalendarFeedModelFromJson(json);

@override final  DateTime from;
@override final  DateTime to;
 final  List<EventModel> _events;
@override@JsonKey() List<EventModel> get events {
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_events);
}

 final  List<HabitOccurrenceModel> _habitOccurrences;
@override@JsonKey() List<HabitOccurrenceModel> get habitOccurrences {
  if (_habitOccurrences is EqualUnmodifiableListView) return _habitOccurrences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habitOccurrences);
}

 final  List<CountdownOccurrenceModel> _countdownOccurrences;
@override@JsonKey() List<CountdownOccurrenceModel> get countdownOccurrences {
  if (_countdownOccurrences is EqualUnmodifiableListView) return _countdownOccurrences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_countdownOccurrences);
}


/// Create a copy of CalendarFeedModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarFeedModelCopyWith<_CalendarFeedModel> get copyWith => __$CalendarFeedModelCopyWithImpl<_CalendarFeedModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalendarFeedModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarFeedModel&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&const DeepCollectionEquality().equals(other.events, _events)&&const DeepCollectionEquality().equals(other.habitOccurrences, _habitOccurrences)&&const DeepCollectionEquality().equals(other.countdownOccurrences, _countdownOccurrences));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,from,to,const DeepCollectionEquality().hash(_events),const DeepCollectionEquality().hash(_habitOccurrences),const DeepCollectionEquality().hash(_countdownOccurrences));
}

@override
String toString() {
    return 'CalendarFeedModel(from: $from, to: $to, events: $events, habitOccurrences: $habitOccurrences, countdownOccurrences: $countdownOccurrences)';
}


}

/// @nodoc
abstract mixin class _$CalendarFeedModelCopyWith<$Res> implements $CalendarFeedModelCopyWith<$Res> {
  factory _$CalendarFeedModelCopyWith(_CalendarFeedModel value, $Res Function(_CalendarFeedModel) _then) = __$CalendarFeedModelCopyWithImpl;
@override @useResult
$Res call({
 DateTime from, DateTime to, List<EventModel> events, List<HabitOccurrenceModel> habitOccurrences, List<CountdownOccurrenceModel> countdownOccurrences
});




}
/// @nodoc
class __$CalendarFeedModelCopyWithImpl<$Res>
    implements _$CalendarFeedModelCopyWith<$Res> {
  __$CalendarFeedModelCopyWithImpl(this._self, this._then);

  final _CalendarFeedModel _self;
  final $Res Function(_CalendarFeedModel) _then;

/// Create a copy of CalendarFeedModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,Object? events = null,Object? habitOccurrences = null,Object? countdownOccurrences = null,}) {
  return _then(_CalendarFeedModel(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime,events: null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<EventModel>,habitOccurrences: null == habitOccurrences ? _self._habitOccurrences : habitOccurrences // ignore: cast_nullable_to_non_nullable
as List<HabitOccurrenceModel>,countdownOccurrences: null == countdownOccurrences ? _self._countdownOccurrences : countdownOccurrences // ignore: cast_nullable_to_non_nullable
as List<CountdownOccurrenceModel>,
  ));
}


}

// dart format on
