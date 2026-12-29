// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'countdown_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CountdownModel {

@JsonKey(name: '_id') String get id; String get ownerId; String get name; DateTime get targetDate; String get icon; String get color; CountdownType get type; TimerMode get timerMode; String? get repeatRule; List<Map<String, dynamic>> get reminders; bool get constantReminder; bool get showAge; String get showInSmartList; DateTime? get effectiveDate; String? get effectiveDateKey; int get daysDelta; String get label; int? get ageYears; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of CountdownModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountdownModelCopyWith<CountdownModel> get copyWith => _$CountdownModelCopyWithImpl<CountdownModel>(this as CountdownModel, _$identity);

  /// Serializes this CountdownModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CountdownModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CountdownModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.ownerId, _this.ownerId) || other.ownerId == _this.ownerId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.targetDate, _this.targetDate) || other.targetDate == _this.targetDate)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.timerMode, _this.timerMode) || other.timerMode == _this.timerMode)&&(identical(other.repeatRule, _this.repeatRule) || other.repeatRule == _this.repeatRule)&&const DeepCollectionEquality().equals(other.reminders, _this.reminders)&&(identical(other.constantReminder, _this.constantReminder) || other.constantReminder == _this.constantReminder)&&(identical(other.showAge, _this.showAge) || other.showAge == _this.showAge)&&(identical(other.showInSmartList, _this.showInSmartList) || other.showInSmartList == _this.showInSmartList)&&(identical(other.effectiveDate, _this.effectiveDate) || other.effectiveDate == _this.effectiveDate)&&(identical(other.effectiveDateKey, _this.effectiveDateKey) || other.effectiveDateKey == _this.effectiveDateKey)&&(identical(other.daysDelta, _this.daysDelta) || other.daysDelta == _this.daysDelta)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.ageYears, _this.ageYears) || other.ageYears == _this.ageYears)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CountdownModel;
  return Object.hashAll([runtimeType,_this.id,_this.ownerId,_this.name,_this.targetDate,_this.icon,_this.color,_this.type,_this.timerMode,_this.repeatRule,const DeepCollectionEquality().hash(_this.reminders),_this.constantReminder,_this.showAge,_this.showInSmartList,_this.effectiveDate,_this.effectiveDateKey,_this.daysDelta,_this.label,_this.ageYears,_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as CountdownModel;
  return 'CountdownModel(id: ${_this.id}, ownerId: ${_this.ownerId}, name: ${_this.name}, targetDate: ${_this.targetDate}, icon: ${_this.icon}, color: ${_this.color}, type: ${_this.type}, timerMode: ${_this.timerMode}, repeatRule: ${_this.repeatRule}, reminders: ${_this.reminders}, constantReminder: ${_this.constantReminder}, showAge: ${_this.showAge}, showInSmartList: ${_this.showInSmartList}, effectiveDate: ${_this.effectiveDate}, effectiveDateKey: ${_this.effectiveDateKey}, daysDelta: ${_this.daysDelta}, label: ${_this.label}, ageYears: ${_this.ageYears}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $CountdownModelCopyWith<$Res>  {
  factory $CountdownModelCopyWith(CountdownModel value, $Res Function(CountdownModel) _then) = _$CountdownModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id') String id, String ownerId, String name, DateTime targetDate, String icon, String color, CountdownType type, TimerMode timerMode, String? repeatRule, List<Map<String, dynamic>> reminders, bool constantReminder, bool showAge, String showInSmartList, DateTime? effectiveDate, String? effectiveDateKey, int daysDelta, String label, int? ageYears, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$CountdownModelCopyWithImpl<$Res>
    implements $CountdownModelCopyWith<$Res> {
  _$CountdownModelCopyWithImpl(this._self, this._then);

  final CountdownModel _self;
  final $Res Function(CountdownModel) _then;

/// Create a copy of CountdownModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ownerId = null,Object? name = null,Object? targetDate = null,Object? icon = null,Object? color = null,Object? type = null,Object? timerMode = null,Object? repeatRule = freezed,Object? reminders = null,Object? constantReminder = null,Object? showAge = null,Object? showInSmartList = null,Object? effectiveDate = freezed,Object? effectiveDateKey = freezed,Object? daysDelta = null,Object? label = null,Object? ageYears = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(CountdownModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,targetDate: null == targetDate ? _self.targetDate : targetDate // ignore: cast_nullable_to_non_nullable
as DateTime,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CountdownType,timerMode: null == timerMode ? _self.timerMode : timerMode // ignore: cast_nullable_to_non_nullable
as TimerMode,repeatRule: freezed == repeatRule ? _self.repeatRule : repeatRule // ignore: cast_nullable_to_non_nullable
as String?,reminders: null == reminders ? _self.reminders : reminders // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,constantReminder: null == constantReminder ? _self.constantReminder : constantReminder // ignore: cast_nullable_to_non_nullable
as bool,showAge: null == showAge ? _self.showAge : showAge // ignore: cast_nullable_to_non_nullable
as bool,showInSmartList: null == showInSmartList ? _self.showInSmartList : showInSmartList // ignore: cast_nullable_to_non_nullable
as String,effectiveDate: freezed == effectiveDate ? _self.effectiveDate : effectiveDate // ignore: cast_nullable_to_non_nullable
as DateTime?,effectiveDateKey: freezed == effectiveDateKey ? _self.effectiveDateKey : effectiveDateKey // ignore: cast_nullable_to_non_nullable
as String?,daysDelta: null == daysDelta ? _self.daysDelta : daysDelta // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,ageYears: freezed == ageYears ? _self.ageYears : ageYears // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [CountdownModel].
extension CountdownModelPatterns on CountdownModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CountdownModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CountdownModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CountdownModel value)  $default,){
final _that = this;
switch (_that) {
case _CountdownModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CountdownModel value)?  $default,){
final _that = this;
switch (_that) {
case _CountdownModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String ownerId,  String name,  DateTime targetDate,  String icon,  String color,  CountdownType type,  TimerMode timerMode,  String? repeatRule,  List<Map<String, dynamic>> reminders,  bool constantReminder,  bool showAge,  String showInSmartList,  DateTime? effectiveDate,  String? effectiveDateKey,  int daysDelta,  String label,  int? ageYears,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CountdownModel() when $default != null:
return $default(_that.id,_that.ownerId,_that.name,_that.targetDate,_that.icon,_that.color,_that.type,_that.timerMode,_that.repeatRule,_that.reminders,_that.constantReminder,_that.showAge,_that.showInSmartList,_that.effectiveDate,_that.effectiveDateKey,_that.daysDelta,_that.label,_that.ageYears,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String ownerId,  String name,  DateTime targetDate,  String icon,  String color,  CountdownType type,  TimerMode timerMode,  String? repeatRule,  List<Map<String, dynamic>> reminders,  bool constantReminder,  bool showAge,  String showInSmartList,  DateTime? effectiveDate,  String? effectiveDateKey,  int daysDelta,  String label,  int? ageYears,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CountdownModel():
return $default(_that.id,_that.ownerId,_that.name,_that.targetDate,_that.icon,_that.color,_that.type,_that.timerMode,_that.repeatRule,_that.reminders,_that.constantReminder,_that.showAge,_that.showInSmartList,_that.effectiveDate,_that.effectiveDateKey,_that.daysDelta,_that.label,_that.ageYears,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id')  String id,  String ownerId,  String name,  DateTime targetDate,  String icon,  String color,  CountdownType type,  TimerMode timerMode,  String? repeatRule,  List<Map<String, dynamic>> reminders,  bool constantReminder,  bool showAge,  String showInSmartList,  DateTime? effectiveDate,  String? effectiveDateKey,  int daysDelta,  String label,  int? ageYears,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CountdownModel() when $default != null:
return $default(_that.id,_that.ownerId,_that.name,_that.targetDate,_that.icon,_that.color,_that.type,_that.timerMode,_that.repeatRule,_that.reminders,_that.constantReminder,_that.showAge,_that.showInSmartList,_that.effectiveDate,_that.effectiveDateKey,_that.daysDelta,_that.label,_that.ageYears,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CountdownModel extends CountdownModel {
  const _CountdownModel({@JsonKey(name: '_id') required this.id, required this.ownerId, required this.name, required this.targetDate, this.icon = 'hourglass', this.color = '#3B82F6', this.type = CountdownType.countdown, this.timerMode = TimerMode.countdown, this.repeatRule,  List<Map<String, dynamic>> reminders = const [], this.constantReminder = false, this.showAge = false, this.showInSmartList = 'on_the_day', this.effectiveDate, this.effectiveDateKey, this.daysDelta = 0, this.label = 'Days Left', this.ageYears, this.createdAt, this.updatedAt}): _reminders = reminders,super._();
  factory _CountdownModel.fromJson(Map<String, dynamic> json) => _$CountdownModelFromJson(json);

@override@JsonKey(name: '_id') final  String id;
@override final  String ownerId;
@override final  String name;
@override final  DateTime targetDate;
@override@JsonKey() final  String icon;
@override@JsonKey() final  String color;
@override@JsonKey() final  CountdownType type;
@override@JsonKey() final  TimerMode timerMode;
@override final  String? repeatRule;
 final  List<Map<String, dynamic>> _reminders;
@override@JsonKey() List<Map<String, dynamic>> get reminders {
  if (_reminders is EqualUnmodifiableListView) return _reminders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reminders);
}

@override@JsonKey() final  bool constantReminder;
@override@JsonKey() final  bool showAge;
@override@JsonKey() final  String showInSmartList;
@override final  DateTime? effectiveDate;
@override final  String? effectiveDateKey;
@override@JsonKey() final  int daysDelta;
@override@JsonKey() final  String label;
@override final  int? ageYears;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of CountdownModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CountdownModelCopyWith<_CountdownModel> get copyWith => __$CountdownModelCopyWithImpl<_CountdownModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CountdownModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CountdownModel&&(identical(other.id, id) || other.id == id)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.name, name) || other.name == name)&&(identical(other.targetDate, targetDate) || other.targetDate == targetDate)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.type, type) || other.type == type)&&(identical(other.timerMode, timerMode) || other.timerMode == timerMode)&&(identical(other.repeatRule, repeatRule) || other.repeatRule == repeatRule)&&const DeepCollectionEquality().equals(other.reminders, _reminders)&&(identical(other.constantReminder, constantReminder) || other.constantReminder == constantReminder)&&(identical(other.showAge, showAge) || other.showAge == showAge)&&(identical(other.showInSmartList, showInSmartList) || other.showInSmartList == showInSmartList)&&(identical(other.effectiveDate, effectiveDate) || other.effectiveDate == effectiveDate)&&(identical(other.effectiveDateKey, effectiveDateKey) || other.effectiveDateKey == effectiveDateKey)&&(identical(other.daysDelta, daysDelta) || other.daysDelta == daysDelta)&&(identical(other.label, label) || other.label == label)&&(identical(other.ageYears, ageYears) || other.ageYears == ageYears)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,ownerId,name,targetDate,icon,color,type,timerMode,repeatRule,const DeepCollectionEquality().hash(_reminders),constantReminder,showAge,showInSmartList,effectiveDate,effectiveDateKey,daysDelta,label,ageYears,createdAt,updatedAt]);
}

@override
String toString() {
    return 'CountdownModel(id: $id, ownerId: $ownerId, name: $name, targetDate: $targetDate, icon: $icon, color: $color, type: $type, timerMode: $timerMode, repeatRule: $repeatRule, reminders: $reminders, constantReminder: $constantReminder, showAge: $showAge, showInSmartList: $showInSmartList, effectiveDate: $effectiveDate, effectiveDateKey: $effectiveDateKey, daysDelta: $daysDelta, label: $label, ageYears: $ageYears, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CountdownModelCopyWith<$Res> implements $CountdownModelCopyWith<$Res> {
  factory _$CountdownModelCopyWith(_CountdownModel value, $Res Function(_CountdownModel) _then) = __$CountdownModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id') String id, String ownerId, String name, DateTime targetDate, String icon, String color, CountdownType type, TimerMode timerMode, String? repeatRule, List<Map<String, dynamic>> reminders, bool constantReminder, bool showAge, String showInSmartList, DateTime? effectiveDate, String? effectiveDateKey, int daysDelta, String label, int? ageYears, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$CountdownModelCopyWithImpl<$Res>
    implements _$CountdownModelCopyWith<$Res> {
  __$CountdownModelCopyWithImpl(this._self, this._then);

  final _CountdownModel _self;
  final $Res Function(_CountdownModel) _then;

/// Create a copy of CountdownModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ownerId = null,Object? name = null,Object? targetDate = null,Object? icon = null,Object? color = null,Object? type = null,Object? timerMode = null,Object? repeatRule = freezed,Object? reminders = null,Object? constantReminder = null,Object? showAge = null,Object? showInSmartList = null,Object? effectiveDate = freezed,Object? effectiveDateKey = freezed,Object? daysDelta = null,Object? label = null,Object? ageYears = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_CountdownModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,targetDate: null == targetDate ? _self.targetDate : targetDate // ignore: cast_nullable_to_non_nullable
as DateTime,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CountdownType,timerMode: null == timerMode ? _self.timerMode : timerMode // ignore: cast_nullable_to_non_nullable
as TimerMode,repeatRule: freezed == repeatRule ? _self.repeatRule : repeatRule // ignore: cast_nullable_to_non_nullable
as String?,reminders: null == reminders ? _self._reminders : reminders // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,constantReminder: null == constantReminder ? _self.constantReminder : constantReminder // ignore: cast_nullable_to_non_nullable
as bool,showAge: null == showAge ? _self.showAge : showAge // ignore: cast_nullable_to_non_nullable
as bool,showInSmartList: null == showInSmartList ? _self.showInSmartList : showInSmartList // ignore: cast_nullable_to_non_nullable
as String,effectiveDate: freezed == effectiveDate ? _self.effectiveDate : effectiveDate // ignore: cast_nullable_to_non_nullable
as DateTime?,effectiveDateKey: freezed == effectiveDateKey ? _self.effectiveDateKey : effectiveDateKey // ignore: cast_nullable_to_non_nullable
as String?,daysDelta: null == daysDelta ? _self.daysDelta : daysDelta // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,ageYears: freezed == ageYears ? _self.ageYears : ageYears // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
