// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitGoalEntity {

 HabitGoalType get type; double get targetAmount; String get unit; HabitCheckingMode get checkingMode; double get recordStep;
/// Create a copy of HabitGoalEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitGoalEntityCopyWith<HabitGoalEntity> get copyWith => _$HabitGoalEntityCopyWithImpl<HabitGoalEntity>(this as HabitGoalEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HabitGoalEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitGoalEntity&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.targetAmount, _this.targetAmount) || other.targetAmount == _this.targetAmount)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.checkingMode, _this.checkingMode) || other.checkingMode == _this.checkingMode)&&(identical(other.recordStep, _this.recordStep) || other.recordStep == _this.recordStep));
}


@override
int get hashCode {
  final _this = this as HabitGoalEntity;
  return Object.hash(runtimeType,_this.type,_this.targetAmount,_this.unit,_this.checkingMode,_this.recordStep);
}

@override
String toString() {
  final _this = this as HabitGoalEntity;
  return 'HabitGoalEntity(type: ${_this.type}, targetAmount: ${_this.targetAmount}, unit: ${_this.unit}, checkingMode: ${_this.checkingMode}, recordStep: ${_this.recordStep})';
}


}

/// @nodoc
abstract mixin class $HabitGoalEntityCopyWith<$Res>  {
  factory $HabitGoalEntityCopyWith(HabitGoalEntity value, $Res Function(HabitGoalEntity) _then) = _$HabitGoalEntityCopyWithImpl;
@useResult
$Res call({
 HabitGoalType type, double targetAmount, String unit, HabitCheckingMode checkingMode, double recordStep
});




}
/// @nodoc
class _$HabitGoalEntityCopyWithImpl<$Res>
    implements $HabitGoalEntityCopyWith<$Res> {
  _$HabitGoalEntityCopyWithImpl(this._self, this._then);

  final HabitGoalEntity _self;
  final $Res Function(HabitGoalEntity) _then;

/// Create a copy of HabitGoalEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? targetAmount = null,Object? unit = null,Object? checkingMode = null,Object? recordStep = null,}) {
  return _then(HabitGoalEntity(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as HabitGoalType,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,checkingMode: null == checkingMode ? _self.checkingMode : checkingMode // ignore: cast_nullable_to_non_nullable
as HabitCheckingMode,recordStep: null == recordStep ? _self.recordStep : recordStep // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitGoalEntity].
extension HabitGoalEntityPatterns on HabitGoalEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitGoalEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitGoalEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitGoalEntity value)  $default,){
final _that = this;
switch (_that) {
case _HabitGoalEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitGoalEntity value)?  $default,){
final _that = this;
switch (_that) {
case _HabitGoalEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HabitGoalType type,  double targetAmount,  String unit,  HabitCheckingMode checkingMode,  double recordStep)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitGoalEntity() when $default != null:
return $default(_that.type,_that.targetAmount,_that.unit,_that.checkingMode,_that.recordStep);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HabitGoalType type,  double targetAmount,  String unit,  HabitCheckingMode checkingMode,  double recordStep)  $default,) {final _that = this;
switch (_that) {
case _HabitGoalEntity():
return $default(_that.type,_that.targetAmount,_that.unit,_that.checkingMode,_that.recordStep);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HabitGoalType type,  double targetAmount,  String unit,  HabitCheckingMode checkingMode,  double recordStep)?  $default,) {final _that = this;
switch (_that) {
case _HabitGoalEntity() when $default != null:
return $default(_that.type,_that.targetAmount,_that.unit,_that.checkingMode,_that.recordStep);case _:
  return null;

}
}

}

/// @nodoc


class _HabitGoalEntity implements HabitGoalEntity {
  const _HabitGoalEntity({this.type = HabitGoalType.achieveAll, this.targetAmount = 1, this.unit = 'Count', this.checkingMode = HabitCheckingMode.auto, this.recordStep = 1});
  

@override@JsonKey() final  HabitGoalType type;
@override@JsonKey() final  double targetAmount;
@override@JsonKey() final  String unit;
@override@JsonKey() final  HabitCheckingMode checkingMode;
@override@JsonKey() final  double recordStep;

/// Create a copy of HabitGoalEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitGoalEntityCopyWith<_HabitGoalEntity> get copyWith => __$HabitGoalEntityCopyWithImpl<_HabitGoalEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitGoalEntity&&(identical(other.type, type) || other.type == type)&&(identical(other.targetAmount, targetAmount) || other.targetAmount == targetAmount)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.checkingMode, checkingMode) || other.checkingMode == checkingMode)&&(identical(other.recordStep, recordStep) || other.recordStep == recordStep));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,targetAmount,unit,checkingMode,recordStep);
}

@override
String toString() {
    return 'HabitGoalEntity(type: $type, targetAmount: $targetAmount, unit: $unit, checkingMode: $checkingMode, recordStep: $recordStep)';
}


}

/// @nodoc
abstract mixin class _$HabitGoalEntityCopyWith<$Res> implements $HabitGoalEntityCopyWith<$Res> {
  factory _$HabitGoalEntityCopyWith(_HabitGoalEntity value, $Res Function(_HabitGoalEntity) _then) = __$HabitGoalEntityCopyWithImpl;
@override @useResult
$Res call({
 HabitGoalType type, double targetAmount, String unit, HabitCheckingMode checkingMode, double recordStep
});




}
/// @nodoc
class __$HabitGoalEntityCopyWithImpl<$Res>
    implements _$HabitGoalEntityCopyWith<$Res> {
  __$HabitGoalEntityCopyWithImpl(this._self, this._then);

  final _HabitGoalEntity _self;
  final $Res Function(_HabitGoalEntity) _then;

/// Create a copy of HabitGoalEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? targetAmount = null,Object? unit = null,Object? checkingMode = null,Object? recordStep = null,}) {
  return _then(_HabitGoalEntity(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as HabitGoalType,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,checkingMode: null == checkingMode ? _self.checkingMode : checkingMode // ignore: cast_nullable_to_non_nullable
as HabitCheckingMode,recordStep: null == recordStep ? _self.recordStep : recordStep // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$HabitLogEntity {

 String get id; String get habitId; String get ownerId; String get dateKey; double get value; bool get completed; String get note; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of HabitLogEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitLogEntityCopyWith<HabitLogEntity> get copyWith => _$HabitLogEntityCopyWithImpl<HabitLogEntity>(this as HabitLogEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HabitLogEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitLogEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.habitId, _this.habitId) || other.habitId == _this.habitId)&&(identical(other.ownerId, _this.ownerId) || other.ownerId == _this.ownerId)&&(identical(other.dateKey, _this.dateKey) || other.dateKey == _this.dateKey)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.completed, _this.completed) || other.completed == _this.completed)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as HabitLogEntity;
  return Object.hash(runtimeType,_this.id,_this.habitId,_this.ownerId,_this.dateKey,_this.value,_this.completed,_this.note,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as HabitLogEntity;
  return 'HabitLogEntity(id: ${_this.id}, habitId: ${_this.habitId}, ownerId: ${_this.ownerId}, dateKey: ${_this.dateKey}, value: ${_this.value}, completed: ${_this.completed}, note: ${_this.note}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $HabitLogEntityCopyWith<$Res>  {
  factory $HabitLogEntityCopyWith(HabitLogEntity value, $Res Function(HabitLogEntity) _then) = _$HabitLogEntityCopyWithImpl;
@useResult
$Res call({
 String id, String habitId, String ownerId, String dateKey, double value, bool completed, String note, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$HabitLogEntityCopyWithImpl<$Res>
    implements $HabitLogEntityCopyWith<$Res> {
  _$HabitLogEntityCopyWithImpl(this._self, this._then);

  final HabitLogEntity _self;
  final $Res Function(HabitLogEntity) _then;

/// Create a copy of HabitLogEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? habitId = null,Object? ownerId = null,Object? dateKey = null,Object? value = null,Object? completed = null,Object? note = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(HabitLogEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,dateKey: null == dateKey ? _self.dateKey : dateKey // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitLogEntity].
extension HabitLogEntityPatterns on HabitLogEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitLogEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitLogEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitLogEntity value)  $default,){
final _that = this;
switch (_that) {
case _HabitLogEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitLogEntity value)?  $default,){
final _that = this;
switch (_that) {
case _HabitLogEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String habitId,  String ownerId,  String dateKey,  double value,  bool completed,  String note,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitLogEntity() when $default != null:
return $default(_that.id,_that.habitId,_that.ownerId,_that.dateKey,_that.value,_that.completed,_that.note,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String habitId,  String ownerId,  String dateKey,  double value,  bool completed,  String note,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _HabitLogEntity():
return $default(_that.id,_that.habitId,_that.ownerId,_that.dateKey,_that.value,_that.completed,_that.note,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String habitId,  String ownerId,  String dateKey,  double value,  bool completed,  String note,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _HabitLogEntity() when $default != null:
return $default(_that.id,_that.habitId,_that.ownerId,_that.dateKey,_that.value,_that.completed,_that.note,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _HabitLogEntity implements HabitLogEntity {
  const _HabitLogEntity({required this.id, required this.habitId, required this.ownerId, required this.dateKey, this.value = 0, this.completed = false, this.note = '', this.createdAt, this.updatedAt});
  

@override final  String id;
@override final  String habitId;
@override final  String ownerId;
@override final  String dateKey;
@override@JsonKey() final  double value;
@override@JsonKey() final  bool completed;
@override@JsonKey() final  String note;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of HabitLogEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitLogEntityCopyWith<_HabitLogEntity> get copyWith => __$HabitLogEntityCopyWithImpl<_HabitLogEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitLogEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.habitId, habitId) || other.habitId == habitId)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.dateKey, dateKey) || other.dateKey == dateKey)&&(identical(other.value, value) || other.value == value)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,habitId,ownerId,dateKey,value,completed,note,createdAt,updatedAt);
}

@override
String toString() {
    return 'HabitLogEntity(id: $id, habitId: $habitId, ownerId: $ownerId, dateKey: $dateKey, value: $value, completed: $completed, note: $note, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$HabitLogEntityCopyWith<$Res> implements $HabitLogEntityCopyWith<$Res> {
  factory _$HabitLogEntityCopyWith(_HabitLogEntity value, $Res Function(_HabitLogEntity) _then) = __$HabitLogEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String habitId, String ownerId, String dateKey, double value, bool completed, String note, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$HabitLogEntityCopyWithImpl<$Res>
    implements _$HabitLogEntityCopyWith<$Res> {
  __$HabitLogEntityCopyWithImpl(this._self, this._then);

  final _HabitLogEntity _self;
  final $Res Function(_HabitLogEntity) _then;

/// Create a copy of HabitLogEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? habitId = null,Object? ownerId = null,Object? dateKey = null,Object? value = null,Object? completed = null,Object? note = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_HabitLogEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,habitId: null == habitId ? _self.habitId : habitId // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,dateKey: null == dateKey ? _self.dateKey : dateKey // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$HabitEntity {

 String get id; String get ownerId; String get name; DateTime get startDate; String get description; String get icon; String get color; String get section; HabitFrequencyType get frequencyType; List<int> get weekDays; int get intervalDays; int get weeklyTarget; int? get goalDays; HabitGoalEntity get goal; List<String> get reminders; bool get constantReminder; bool get autoPopupLog; bool get showInCalendar; bool get archived; int get sortOrder; int get currentStreak; bool get isDueOnDate; HabitLogEntity? get dateLog; List<HabitLogEntity> get logs; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of HabitEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitEntityCopyWith<HabitEntity> get copyWith => _$HabitEntityCopyWithImpl<HabitEntity>(this as HabitEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HabitEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.ownerId, _this.ownerId) || other.ownerId == _this.ownerId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.section, _this.section) || other.section == _this.section)&&(identical(other.frequencyType, _this.frequencyType) || other.frequencyType == _this.frequencyType)&&const DeepCollectionEquality().equals(other.weekDays, _this.weekDays)&&(identical(other.intervalDays, _this.intervalDays) || other.intervalDays == _this.intervalDays)&&(identical(other.weeklyTarget, _this.weeklyTarget) || other.weeklyTarget == _this.weeklyTarget)&&(identical(other.goalDays, _this.goalDays) || other.goalDays == _this.goalDays)&&(identical(other.goal, _this.goal) || other.goal == _this.goal)&&const DeepCollectionEquality().equals(other.reminders, _this.reminders)&&(identical(other.constantReminder, _this.constantReminder) || other.constantReminder == _this.constantReminder)&&(identical(other.autoPopupLog, _this.autoPopupLog) || other.autoPopupLog == _this.autoPopupLog)&&(identical(other.showInCalendar, _this.showInCalendar) || other.showInCalendar == _this.showInCalendar)&&(identical(other.archived, _this.archived) || other.archived == _this.archived)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder)&&(identical(other.currentStreak, _this.currentStreak) || other.currentStreak == _this.currentStreak)&&(identical(other.isDueOnDate, _this.isDueOnDate) || other.isDueOnDate == _this.isDueOnDate)&&(identical(other.dateLog, _this.dateLog) || other.dateLog == _this.dateLog)&&const DeepCollectionEquality().equals(other.logs, _this.logs)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as HabitEntity;
  return Object.hashAll([runtimeType,_this.id,_this.ownerId,_this.name,_this.startDate,_this.description,_this.icon,_this.color,_this.section,_this.frequencyType,const DeepCollectionEquality().hash(_this.weekDays),_this.intervalDays,_this.weeklyTarget,_this.goalDays,_this.goal,const DeepCollectionEquality().hash(_this.reminders),_this.constantReminder,_this.autoPopupLog,_this.showInCalendar,_this.archived,_this.sortOrder,_this.currentStreak,_this.isDueOnDate,_this.dateLog,const DeepCollectionEquality().hash(_this.logs),_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as HabitEntity;
  return 'HabitEntity(id: ${_this.id}, ownerId: ${_this.ownerId}, name: ${_this.name}, startDate: ${_this.startDate}, description: ${_this.description}, icon: ${_this.icon}, color: ${_this.color}, section: ${_this.section}, frequencyType: ${_this.frequencyType}, weekDays: ${_this.weekDays}, intervalDays: ${_this.intervalDays}, weeklyTarget: ${_this.weeklyTarget}, goalDays: ${_this.goalDays}, goal: ${_this.goal}, reminders: ${_this.reminders}, constantReminder: ${_this.constantReminder}, autoPopupLog: ${_this.autoPopupLog}, showInCalendar: ${_this.showInCalendar}, archived: ${_this.archived}, sortOrder: ${_this.sortOrder}, currentStreak: ${_this.currentStreak}, isDueOnDate: ${_this.isDueOnDate}, dateLog: ${_this.dateLog}, logs: ${_this.logs}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $HabitEntityCopyWith<$Res>  {
  factory $HabitEntityCopyWith(HabitEntity value, $Res Function(HabitEntity) _then) = _$HabitEntityCopyWithImpl;
@useResult
$Res call({
 String id, String ownerId, String name, DateTime startDate, String description, String icon, String color, String section, HabitFrequencyType frequencyType, List<int> weekDays, int intervalDays, int weeklyTarget, int? goalDays, HabitGoalEntity goal, List<String> reminders, bool constantReminder, bool autoPopupLog, bool showInCalendar, bool archived, int sortOrder, int currentStreak, bool isDueOnDate, HabitLogEntity? dateLog, List<HabitLogEntity> logs, DateTime? createdAt, DateTime? updatedAt
});


$HabitGoalEntityCopyWith<$Res> get goal;$HabitLogEntityCopyWith<$Res>? get dateLog;

}
/// @nodoc
class _$HabitEntityCopyWithImpl<$Res>
    implements $HabitEntityCopyWith<$Res> {
  _$HabitEntityCopyWithImpl(this._self, this._then);

  final HabitEntity _self;
  final $Res Function(HabitEntity) _then;

/// Create a copy of HabitEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ownerId = null,Object? name = null,Object? startDate = null,Object? description = null,Object? icon = null,Object? color = null,Object? section = null,Object? frequencyType = null,Object? weekDays = null,Object? intervalDays = null,Object? weeklyTarget = null,Object? goalDays = freezed,Object? goal = null,Object? reminders = null,Object? constantReminder = null,Object? autoPopupLog = null,Object? showInCalendar = null,Object? archived = null,Object? sortOrder = null,Object? currentStreak = null,Object? isDueOnDate = null,Object? dateLog = freezed,Object? logs = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(HabitEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String,frequencyType: null == frequencyType ? _self.frequencyType : frequencyType // ignore: cast_nullable_to_non_nullable
as HabitFrequencyType,weekDays: null == weekDays ? _self.weekDays : weekDays // ignore: cast_nullable_to_non_nullable
as List<int>,intervalDays: null == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int,weeklyTarget: null == weeklyTarget ? _self.weeklyTarget : weeklyTarget // ignore: cast_nullable_to_non_nullable
as int,goalDays: freezed == goalDays ? _self.goalDays : goalDays // ignore: cast_nullable_to_non_nullable
as int?,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as HabitGoalEntity,reminders: null == reminders ? _self.reminders : reminders // ignore: cast_nullable_to_non_nullable
as List<String>,constantReminder: null == constantReminder ? _self.constantReminder : constantReminder // ignore: cast_nullable_to_non_nullable
as bool,autoPopupLog: null == autoPopupLog ? _self.autoPopupLog : autoPopupLog // ignore: cast_nullable_to_non_nullable
as bool,showInCalendar: null == showInCalendar ? _self.showInCalendar : showInCalendar // ignore: cast_nullable_to_non_nullable
as bool,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,isDueOnDate: null == isDueOnDate ? _self.isDueOnDate : isDueOnDate // ignore: cast_nullable_to_non_nullable
as bool,dateLog: freezed == dateLog ? _self.dateLog : dateLog // ignore: cast_nullable_to_non_nullable
as HabitLogEntity?,logs: null == logs ? _self.logs : logs // ignore: cast_nullable_to_non_nullable
as List<HabitLogEntity>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of HabitEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitGoalEntityCopyWith<$Res> get goal {
  
  return $HabitGoalEntityCopyWith<$Res>(_self.goal, (value) {
    return _then(_self.copyWith(goal: value));
  });
}/// Create a copy of HabitEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitLogEntityCopyWith<$Res>? get dateLog {
    if (_self.dateLog == null) {
    return null;
  }

  return $HabitLogEntityCopyWith<$Res>(_self.dateLog!, (value) {
    return _then(_self.copyWith(dateLog: value));
  });
}
}


/// Adds pattern-matching-related methods to [HabitEntity].
extension HabitEntityPatterns on HabitEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitEntity value)  $default,){
final _that = this;
switch (_that) {
case _HabitEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitEntity value)?  $default,){
final _that = this;
switch (_that) {
case _HabitEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String ownerId,  String name,  DateTime startDate,  String description,  String icon,  String color,  String section,  HabitFrequencyType frequencyType,  List<int> weekDays,  int intervalDays,  int weeklyTarget,  int? goalDays,  HabitGoalEntity goal,  List<String> reminders,  bool constantReminder,  bool autoPopupLog,  bool showInCalendar,  bool archived,  int sortOrder,  int currentStreak,  bool isDueOnDate,  HabitLogEntity? dateLog,  List<HabitLogEntity> logs,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitEntity() when $default != null:
return $default(_that.id,_that.ownerId,_that.name,_that.startDate,_that.description,_that.icon,_that.color,_that.section,_that.frequencyType,_that.weekDays,_that.intervalDays,_that.weeklyTarget,_that.goalDays,_that.goal,_that.reminders,_that.constantReminder,_that.autoPopupLog,_that.showInCalendar,_that.archived,_that.sortOrder,_that.currentStreak,_that.isDueOnDate,_that.dateLog,_that.logs,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String ownerId,  String name,  DateTime startDate,  String description,  String icon,  String color,  String section,  HabitFrequencyType frequencyType,  List<int> weekDays,  int intervalDays,  int weeklyTarget,  int? goalDays,  HabitGoalEntity goal,  List<String> reminders,  bool constantReminder,  bool autoPopupLog,  bool showInCalendar,  bool archived,  int sortOrder,  int currentStreak,  bool isDueOnDate,  HabitLogEntity? dateLog,  List<HabitLogEntity> logs,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _HabitEntity():
return $default(_that.id,_that.ownerId,_that.name,_that.startDate,_that.description,_that.icon,_that.color,_that.section,_that.frequencyType,_that.weekDays,_that.intervalDays,_that.weeklyTarget,_that.goalDays,_that.goal,_that.reminders,_that.constantReminder,_that.autoPopupLog,_that.showInCalendar,_that.archived,_that.sortOrder,_that.currentStreak,_that.isDueOnDate,_that.dateLog,_that.logs,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String ownerId,  String name,  DateTime startDate,  String description,  String icon,  String color,  String section,  HabitFrequencyType frequencyType,  List<int> weekDays,  int intervalDays,  int weeklyTarget,  int? goalDays,  HabitGoalEntity goal,  List<String> reminders,  bool constantReminder,  bool autoPopupLog,  bool showInCalendar,  bool archived,  int sortOrder,  int currentStreak,  bool isDueOnDate,  HabitLogEntity? dateLog,  List<HabitLogEntity> logs,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _HabitEntity() when $default != null:
return $default(_that.id,_that.ownerId,_that.name,_that.startDate,_that.description,_that.icon,_that.color,_that.section,_that.frequencyType,_that.weekDays,_that.intervalDays,_that.weeklyTarget,_that.goalDays,_that.goal,_that.reminders,_that.constantReminder,_that.autoPopupLog,_that.showInCalendar,_that.archived,_that.sortOrder,_that.currentStreak,_that.isDueOnDate,_that.dateLog,_that.logs,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _HabitEntity implements HabitEntity {
  const _HabitEntity({required this.id, required this.ownerId, required this.name, required this.startDate, this.description = '', this.icon = 'check', this.color = '#3B82F6', this.section = 'Others', this.frequencyType = HabitFrequencyType.daily,  List<int> weekDays = const [1, 2, 3, 4, 5, 6, 7], this.intervalDays = 1, this.weeklyTarget = 1, this.goalDays, this.goal = const HabitGoalEntity(),  List<String> reminders = const [], this.constantReminder = false, this.autoPopupLog = false, this.showInCalendar = true, this.archived = false, this.sortOrder = 0, this.currentStreak = 0, this.isDueOnDate = true, this.dateLog,  List<HabitLogEntity> logs = const [], this.createdAt, this.updatedAt}): _weekDays = weekDays,_reminders = reminders,_logs = logs;
  

@override final  String id;
@override final  String ownerId;
@override final  String name;
@override final  DateTime startDate;
@override@JsonKey() final  String description;
@override@JsonKey() final  String icon;
@override@JsonKey() final  String color;
@override@JsonKey() final  String section;
@override@JsonKey() final  HabitFrequencyType frequencyType;
 final  List<int> _weekDays;
@override@JsonKey() List<int> get weekDays {
  if (_weekDays is EqualUnmodifiableListView) return _weekDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weekDays);
}

@override@JsonKey() final  int intervalDays;
@override@JsonKey() final  int weeklyTarget;
@override final  int? goalDays;
@override@JsonKey() final  HabitGoalEntity goal;
 final  List<String> _reminders;
@override@JsonKey() List<String> get reminders {
  if (_reminders is EqualUnmodifiableListView) return _reminders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reminders);
}

@override@JsonKey() final  bool constantReminder;
@override@JsonKey() final  bool autoPopupLog;
@override@JsonKey() final  bool showInCalendar;
@override@JsonKey() final  bool archived;
@override@JsonKey() final  int sortOrder;
@override@JsonKey() final  int currentStreak;
@override@JsonKey() final  bool isDueOnDate;
@override final  HabitLogEntity? dateLog;
 final  List<HabitLogEntity> _logs;
@override@JsonKey() List<HabitLogEntity> get logs {
  if (_logs is EqualUnmodifiableListView) return _logs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_logs);
}

@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of HabitEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitEntityCopyWith<_HabitEntity> get copyWith => __$HabitEntityCopyWithImpl<_HabitEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.name, name) || other.name == name)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.description, description) || other.description == description)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.section, section) || other.section == section)&&(identical(other.frequencyType, frequencyType) || other.frequencyType == frequencyType)&&const DeepCollectionEquality().equals(other.weekDays, _weekDays)&&(identical(other.intervalDays, intervalDays) || other.intervalDays == intervalDays)&&(identical(other.weeklyTarget, weeklyTarget) || other.weeklyTarget == weeklyTarget)&&(identical(other.goalDays, goalDays) || other.goalDays == goalDays)&&(identical(other.goal, goal) || other.goal == goal)&&const DeepCollectionEquality().equals(other.reminders, _reminders)&&(identical(other.constantReminder, constantReminder) || other.constantReminder == constantReminder)&&(identical(other.autoPopupLog, autoPopupLog) || other.autoPopupLog == autoPopupLog)&&(identical(other.showInCalendar, showInCalendar) || other.showInCalendar == showInCalendar)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.isDueOnDate, isDueOnDate) || other.isDueOnDate == isDueOnDate)&&(identical(other.dateLog, dateLog) || other.dateLog == dateLog)&&const DeepCollectionEquality().equals(other.logs, _logs)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,id,ownerId,name,startDate,description,icon,color,section,frequencyType,const DeepCollectionEquality().hash(_weekDays),intervalDays,weeklyTarget,goalDays,goal,const DeepCollectionEquality().hash(_reminders),constantReminder,autoPopupLog,showInCalendar,archived,sortOrder,currentStreak,isDueOnDate,dateLog,const DeepCollectionEquality().hash(_logs),createdAt,updatedAt]);
}

@override
String toString() {
    return 'HabitEntity(id: $id, ownerId: $ownerId, name: $name, startDate: $startDate, description: $description, icon: $icon, color: $color, section: $section, frequencyType: $frequencyType, weekDays: $weekDays, intervalDays: $intervalDays, weeklyTarget: $weeklyTarget, goalDays: $goalDays, goal: $goal, reminders: $reminders, constantReminder: $constantReminder, autoPopupLog: $autoPopupLog, showInCalendar: $showInCalendar, archived: $archived, sortOrder: $sortOrder, currentStreak: $currentStreak, isDueOnDate: $isDueOnDate, dateLog: $dateLog, logs: $logs, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$HabitEntityCopyWith<$Res> implements $HabitEntityCopyWith<$Res> {
  factory _$HabitEntityCopyWith(_HabitEntity value, $Res Function(_HabitEntity) _then) = __$HabitEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String ownerId, String name, DateTime startDate, String description, String icon, String color, String section, HabitFrequencyType frequencyType, List<int> weekDays, int intervalDays, int weeklyTarget, int? goalDays, HabitGoalEntity goal, List<String> reminders, bool constantReminder, bool autoPopupLog, bool showInCalendar, bool archived, int sortOrder, int currentStreak, bool isDueOnDate, HabitLogEntity? dateLog, List<HabitLogEntity> logs, DateTime? createdAt, DateTime? updatedAt
});


@override $HabitGoalEntityCopyWith<$Res> get goal;@override $HabitLogEntityCopyWith<$Res>? get dateLog;

}
/// @nodoc
class __$HabitEntityCopyWithImpl<$Res>
    implements _$HabitEntityCopyWith<$Res> {
  __$HabitEntityCopyWithImpl(this._self, this._then);

  final _HabitEntity _self;
  final $Res Function(_HabitEntity) _then;

/// Create a copy of HabitEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ownerId = null,Object? name = null,Object? startDate = null,Object? description = null,Object? icon = null,Object? color = null,Object? section = null,Object? frequencyType = null,Object? weekDays = null,Object? intervalDays = null,Object? weeklyTarget = null,Object? goalDays = freezed,Object? goal = null,Object? reminders = null,Object? constantReminder = null,Object? autoPopupLog = null,Object? showInCalendar = null,Object? archived = null,Object? sortOrder = null,Object? currentStreak = null,Object? isDueOnDate = null,Object? dateLog = freezed,Object? logs = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_HabitEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String,frequencyType: null == frequencyType ? _self.frequencyType : frequencyType // ignore: cast_nullable_to_non_nullable
as HabitFrequencyType,weekDays: null == weekDays ? _self._weekDays : weekDays // ignore: cast_nullable_to_non_nullable
as List<int>,intervalDays: null == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int,weeklyTarget: null == weeklyTarget ? _self.weeklyTarget : weeklyTarget // ignore: cast_nullable_to_non_nullable
as int,goalDays: freezed == goalDays ? _self.goalDays : goalDays // ignore: cast_nullable_to_non_nullable
as int?,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as HabitGoalEntity,reminders: null == reminders ? _self._reminders : reminders // ignore: cast_nullable_to_non_nullable
as List<String>,constantReminder: null == constantReminder ? _self.constantReminder : constantReminder // ignore: cast_nullable_to_non_nullable
as bool,autoPopupLog: null == autoPopupLog ? _self.autoPopupLog : autoPopupLog // ignore: cast_nullable_to_non_nullable
as bool,showInCalendar: null == showInCalendar ? _self.showInCalendar : showInCalendar // ignore: cast_nullable_to_non_nullable
as bool,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,isDueOnDate: null == isDueOnDate ? _self.isDueOnDate : isDueOnDate // ignore: cast_nullable_to_non_nullable
as bool,dateLog: freezed == dateLog ? _self.dateLog : dateLog // ignore: cast_nullable_to_non_nullable
as HabitLogEntity?,logs: null == logs ? _self._logs : logs // ignore: cast_nullable_to_non_nullable
as List<HabitLogEntity>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of HabitEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitGoalEntityCopyWith<$Res> get goal {
  
  return $HabitGoalEntityCopyWith<$Res>(_self.goal, (value) {
    return _then(_self.copyWith(goal: value));
  });
}/// Create a copy of HabitEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitLogEntityCopyWith<$Res>? get dateLog {
    if (_self.dateLog == null) {
    return null;
  }

  return $HabitLogEntityCopyWith<$Res>(_self.dateLog!, (value) {
    return _then(_self.copyWith(dateLog: value));
  });
}
}

// dart format on
