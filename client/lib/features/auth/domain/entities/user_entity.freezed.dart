// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserPreferencesEntity {

 String get themeMode; String get colorSeries; String get appIcon; String get fontSize; bool get showSidebarCount; bool get hideNote; bool get showListColor; String get completedTaskStyle; String get timeFormat; String get startWeekOn; String get additionalCalendar; bool get showWeekNumbers; bool get timeZoneEnabled; List<String> get tabBarOrder; Map<String, dynamic> get extra;
/// Create a copy of UserPreferencesEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserPreferencesEntityCopyWith<UserPreferencesEntity> get copyWith => _$UserPreferencesEntityCopyWithImpl<UserPreferencesEntity>(this as UserPreferencesEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UserPreferencesEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserPreferencesEntity&&(identical(other.themeMode, _this.themeMode) || other.themeMode == _this.themeMode)&&(identical(other.colorSeries, _this.colorSeries) || other.colorSeries == _this.colorSeries)&&(identical(other.appIcon, _this.appIcon) || other.appIcon == _this.appIcon)&&(identical(other.fontSize, _this.fontSize) || other.fontSize == _this.fontSize)&&(identical(other.showSidebarCount, _this.showSidebarCount) || other.showSidebarCount == _this.showSidebarCount)&&(identical(other.hideNote, _this.hideNote) || other.hideNote == _this.hideNote)&&(identical(other.showListColor, _this.showListColor) || other.showListColor == _this.showListColor)&&(identical(other.completedTaskStyle, _this.completedTaskStyle) || other.completedTaskStyle == _this.completedTaskStyle)&&(identical(other.timeFormat, _this.timeFormat) || other.timeFormat == _this.timeFormat)&&(identical(other.startWeekOn, _this.startWeekOn) || other.startWeekOn == _this.startWeekOn)&&(identical(other.additionalCalendar, _this.additionalCalendar) || other.additionalCalendar == _this.additionalCalendar)&&(identical(other.showWeekNumbers, _this.showWeekNumbers) || other.showWeekNumbers == _this.showWeekNumbers)&&(identical(other.timeZoneEnabled, _this.timeZoneEnabled) || other.timeZoneEnabled == _this.timeZoneEnabled)&&const DeepCollectionEquality().equals(other.tabBarOrder, _this.tabBarOrder)&&const DeepCollectionEquality().equals(other.extra, _this.extra));
}


@override
int get hashCode {
  final _this = this as UserPreferencesEntity;
  return Object.hash(runtimeType,_this.themeMode,_this.colorSeries,_this.appIcon,_this.fontSize,_this.showSidebarCount,_this.hideNote,_this.showListColor,_this.completedTaskStyle,_this.timeFormat,_this.startWeekOn,_this.additionalCalendar,_this.showWeekNumbers,_this.timeZoneEnabled,const DeepCollectionEquality().hash(_this.tabBarOrder),const DeepCollectionEquality().hash(_this.extra));
}

@override
String toString() {
  final _this = this as UserPreferencesEntity;
  return 'UserPreferencesEntity(themeMode: ${_this.themeMode}, colorSeries: ${_this.colorSeries}, appIcon: ${_this.appIcon}, fontSize: ${_this.fontSize}, showSidebarCount: ${_this.showSidebarCount}, hideNote: ${_this.hideNote}, showListColor: ${_this.showListColor}, completedTaskStyle: ${_this.completedTaskStyle}, timeFormat: ${_this.timeFormat}, startWeekOn: ${_this.startWeekOn}, additionalCalendar: ${_this.additionalCalendar}, showWeekNumbers: ${_this.showWeekNumbers}, timeZoneEnabled: ${_this.timeZoneEnabled}, tabBarOrder: ${_this.tabBarOrder}, extra: ${_this.extra})';
}


}

/// @nodoc
abstract mixin class $UserPreferencesEntityCopyWith<$Res>  {
  factory $UserPreferencesEntityCopyWith(UserPreferencesEntity value, $Res Function(UserPreferencesEntity) _then) = _$UserPreferencesEntityCopyWithImpl;
@useResult
$Res call({
 String themeMode, String colorSeries, String appIcon, String fontSize, bool showSidebarCount, bool hideNote, bool showListColor, String completedTaskStyle, String timeFormat, String startWeekOn, String additionalCalendar, bool showWeekNumbers, bool timeZoneEnabled, List<String> tabBarOrder, Map<String, dynamic> extra
});




}
/// @nodoc
class _$UserPreferencesEntityCopyWithImpl<$Res>
    implements $UserPreferencesEntityCopyWith<$Res> {
  _$UserPreferencesEntityCopyWithImpl(this._self, this._then);

  final UserPreferencesEntity _self;
  final $Res Function(UserPreferencesEntity) _then;

/// Create a copy of UserPreferencesEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? themeMode = null,Object? colorSeries = null,Object? appIcon = null,Object? fontSize = null,Object? showSidebarCount = null,Object? hideNote = null,Object? showListColor = null,Object? completedTaskStyle = null,Object? timeFormat = null,Object? startWeekOn = null,Object? additionalCalendar = null,Object? showWeekNumbers = null,Object? timeZoneEnabled = null,Object? tabBarOrder = null,Object? extra = null,}) {
  return _then(UserPreferencesEntity(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as String,colorSeries: null == colorSeries ? _self.colorSeries : colorSeries // ignore: cast_nullable_to_non_nullable
as String,appIcon: null == appIcon ? _self.appIcon : appIcon // ignore: cast_nullable_to_non_nullable
as String,fontSize: null == fontSize ? _self.fontSize : fontSize // ignore: cast_nullable_to_non_nullable
as String,showSidebarCount: null == showSidebarCount ? _self.showSidebarCount : showSidebarCount // ignore: cast_nullable_to_non_nullable
as bool,hideNote: null == hideNote ? _self.hideNote : hideNote // ignore: cast_nullable_to_non_nullable
as bool,showListColor: null == showListColor ? _self.showListColor : showListColor // ignore: cast_nullable_to_non_nullable
as bool,completedTaskStyle: null == completedTaskStyle ? _self.completedTaskStyle : completedTaskStyle // ignore: cast_nullable_to_non_nullable
as String,timeFormat: null == timeFormat ? _self.timeFormat : timeFormat // ignore: cast_nullable_to_non_nullable
as String,startWeekOn: null == startWeekOn ? _self.startWeekOn : startWeekOn // ignore: cast_nullable_to_non_nullable
as String,additionalCalendar: null == additionalCalendar ? _self.additionalCalendar : additionalCalendar // ignore: cast_nullable_to_non_nullable
as String,showWeekNumbers: null == showWeekNumbers ? _self.showWeekNumbers : showWeekNumbers // ignore: cast_nullable_to_non_nullable
as bool,timeZoneEnabled: null == timeZoneEnabled ? _self.timeZoneEnabled : timeZoneEnabled // ignore: cast_nullable_to_non_nullable
as bool,tabBarOrder: null == tabBarOrder ? _self.tabBarOrder : tabBarOrder // ignore: cast_nullable_to_non_nullable
as List<String>,extra: null == extra ? _self.extra : extra // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [UserPreferencesEntity].
extension UserPreferencesEntityPatterns on UserPreferencesEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserPreferencesEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserPreferencesEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserPreferencesEntity value)  $default,){
final _that = this;
switch (_that) {
case _UserPreferencesEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserPreferencesEntity value)?  $default,){
final _that = this;
switch (_that) {
case _UserPreferencesEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String themeMode,  String colorSeries,  String appIcon,  String fontSize,  bool showSidebarCount,  bool hideNote,  bool showListColor,  String completedTaskStyle,  String timeFormat,  String startWeekOn,  String additionalCalendar,  bool showWeekNumbers,  bool timeZoneEnabled,  List<String> tabBarOrder,  Map<String, dynamic> extra)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserPreferencesEntity() when $default != null:
return $default(_that.themeMode,_that.colorSeries,_that.appIcon,_that.fontSize,_that.showSidebarCount,_that.hideNote,_that.showListColor,_that.completedTaskStyle,_that.timeFormat,_that.startWeekOn,_that.additionalCalendar,_that.showWeekNumbers,_that.timeZoneEnabled,_that.tabBarOrder,_that.extra);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String themeMode,  String colorSeries,  String appIcon,  String fontSize,  bool showSidebarCount,  bool hideNote,  bool showListColor,  String completedTaskStyle,  String timeFormat,  String startWeekOn,  String additionalCalendar,  bool showWeekNumbers,  bool timeZoneEnabled,  List<String> tabBarOrder,  Map<String, dynamic> extra)  $default,) {final _that = this;
switch (_that) {
case _UserPreferencesEntity():
return $default(_that.themeMode,_that.colorSeries,_that.appIcon,_that.fontSize,_that.showSidebarCount,_that.hideNote,_that.showListColor,_that.completedTaskStyle,_that.timeFormat,_that.startWeekOn,_that.additionalCalendar,_that.showWeekNumbers,_that.timeZoneEnabled,_that.tabBarOrder,_that.extra);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String themeMode,  String colorSeries,  String appIcon,  String fontSize,  bool showSidebarCount,  bool hideNote,  bool showListColor,  String completedTaskStyle,  String timeFormat,  String startWeekOn,  String additionalCalendar,  bool showWeekNumbers,  bool timeZoneEnabled,  List<String> tabBarOrder,  Map<String, dynamic> extra)?  $default,) {final _that = this;
switch (_that) {
case _UserPreferencesEntity() when $default != null:
return $default(_that.themeMode,_that.colorSeries,_that.appIcon,_that.fontSize,_that.showSidebarCount,_that.hideNote,_that.showListColor,_that.completedTaskStyle,_that.timeFormat,_that.startWeekOn,_that.additionalCalendar,_that.showWeekNumbers,_that.timeZoneEnabled,_that.tabBarOrder,_that.extra);case _:
  return null;

}
}

}

/// @nodoc


class _UserPreferencesEntity implements UserPreferencesEntity {
  const _UserPreferencesEntity({this.themeMode = 'system', this.colorSeries = 'default', this.appIcon = 'default', this.fontSize = 'default', this.showSidebarCount = true, this.hideNote = false, this.showListColor = true, this.completedTaskStyle = 'default', this.timeFormat = 'system', this.startWeekOn = 'monday', this.additionalCalendar = 'none', this.showWeekNumbers = false, this.timeZoneEnabled = false,  List<String> tabBarOrder = const ['today', 'calendar', 'habits', 'countdown', 'settings'],  Map<String, dynamic> extra = const {}}): _tabBarOrder = tabBarOrder,_extra = extra;
  

@override@JsonKey() final  String themeMode;
@override@JsonKey() final  String colorSeries;
@override@JsonKey() final  String appIcon;
@override@JsonKey() final  String fontSize;
@override@JsonKey() final  bool showSidebarCount;
@override@JsonKey() final  bool hideNote;
@override@JsonKey() final  bool showListColor;
@override@JsonKey() final  String completedTaskStyle;
@override@JsonKey() final  String timeFormat;
@override@JsonKey() final  String startWeekOn;
@override@JsonKey() final  String additionalCalendar;
@override@JsonKey() final  bool showWeekNumbers;
@override@JsonKey() final  bool timeZoneEnabled;
 final  List<String> _tabBarOrder;
@override@JsonKey() List<String> get tabBarOrder {
  if (_tabBarOrder is EqualUnmodifiableListView) return _tabBarOrder;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tabBarOrder);
}

 final  Map<String, dynamic> _extra;
@override@JsonKey() Map<String, dynamic> get extra {
  if (_extra is EqualUnmodifiableMapView) return _extra;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_extra);
}


/// Create a copy of UserPreferencesEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserPreferencesEntityCopyWith<_UserPreferencesEntity> get copyWith => __$UserPreferencesEntityCopyWithImpl<_UserPreferencesEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserPreferencesEntity&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.colorSeries, colorSeries) || other.colorSeries == colorSeries)&&(identical(other.appIcon, appIcon) || other.appIcon == appIcon)&&(identical(other.fontSize, fontSize) || other.fontSize == fontSize)&&(identical(other.showSidebarCount, showSidebarCount) || other.showSidebarCount == showSidebarCount)&&(identical(other.hideNote, hideNote) || other.hideNote == hideNote)&&(identical(other.showListColor, showListColor) || other.showListColor == showListColor)&&(identical(other.completedTaskStyle, completedTaskStyle) || other.completedTaskStyle == completedTaskStyle)&&(identical(other.timeFormat, timeFormat) || other.timeFormat == timeFormat)&&(identical(other.startWeekOn, startWeekOn) || other.startWeekOn == startWeekOn)&&(identical(other.additionalCalendar, additionalCalendar) || other.additionalCalendar == additionalCalendar)&&(identical(other.showWeekNumbers, showWeekNumbers) || other.showWeekNumbers == showWeekNumbers)&&(identical(other.timeZoneEnabled, timeZoneEnabled) || other.timeZoneEnabled == timeZoneEnabled)&&const DeepCollectionEquality().equals(other.tabBarOrder, _tabBarOrder)&&const DeepCollectionEquality().equals(other.extra, _extra));
}


@override
int get hashCode {
    return Object.hash(runtimeType,themeMode,colorSeries,appIcon,fontSize,showSidebarCount,hideNote,showListColor,completedTaskStyle,timeFormat,startWeekOn,additionalCalendar,showWeekNumbers,timeZoneEnabled,const DeepCollectionEquality().hash(_tabBarOrder),const DeepCollectionEquality().hash(_extra));
}

@override
String toString() {
    return 'UserPreferencesEntity(themeMode: $themeMode, colorSeries: $colorSeries, appIcon: $appIcon, fontSize: $fontSize, showSidebarCount: $showSidebarCount, hideNote: $hideNote, showListColor: $showListColor, completedTaskStyle: $completedTaskStyle, timeFormat: $timeFormat, startWeekOn: $startWeekOn, additionalCalendar: $additionalCalendar, showWeekNumbers: $showWeekNumbers, timeZoneEnabled: $timeZoneEnabled, tabBarOrder: $tabBarOrder, extra: $extra)';
}


}

/// @nodoc
abstract mixin class _$UserPreferencesEntityCopyWith<$Res> implements $UserPreferencesEntityCopyWith<$Res> {
  factory _$UserPreferencesEntityCopyWith(_UserPreferencesEntity value, $Res Function(_UserPreferencesEntity) _then) = __$UserPreferencesEntityCopyWithImpl;
@override @useResult
$Res call({
 String themeMode, String colorSeries, String appIcon, String fontSize, bool showSidebarCount, bool hideNote, bool showListColor, String completedTaskStyle, String timeFormat, String startWeekOn, String additionalCalendar, bool showWeekNumbers, bool timeZoneEnabled, List<String> tabBarOrder, Map<String, dynamic> extra
});




}
/// @nodoc
class __$UserPreferencesEntityCopyWithImpl<$Res>
    implements _$UserPreferencesEntityCopyWith<$Res> {
  __$UserPreferencesEntityCopyWithImpl(this._self, this._then);

  final _UserPreferencesEntity _self;
  final $Res Function(_UserPreferencesEntity) _then;

/// Create a copy of UserPreferencesEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? themeMode = null,Object? colorSeries = null,Object? appIcon = null,Object? fontSize = null,Object? showSidebarCount = null,Object? hideNote = null,Object? showListColor = null,Object? completedTaskStyle = null,Object? timeFormat = null,Object? startWeekOn = null,Object? additionalCalendar = null,Object? showWeekNumbers = null,Object? timeZoneEnabled = null,Object? tabBarOrder = null,Object? extra = null,}) {
  return _then(_UserPreferencesEntity(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as String,colorSeries: null == colorSeries ? _self.colorSeries : colorSeries // ignore: cast_nullable_to_non_nullable
as String,appIcon: null == appIcon ? _self.appIcon : appIcon // ignore: cast_nullable_to_non_nullable
as String,fontSize: null == fontSize ? _self.fontSize : fontSize // ignore: cast_nullable_to_non_nullable
as String,showSidebarCount: null == showSidebarCount ? _self.showSidebarCount : showSidebarCount // ignore: cast_nullable_to_non_nullable
as bool,hideNote: null == hideNote ? _self.hideNote : hideNote // ignore: cast_nullable_to_non_nullable
as bool,showListColor: null == showListColor ? _self.showListColor : showListColor // ignore: cast_nullable_to_non_nullable
as bool,completedTaskStyle: null == completedTaskStyle ? _self.completedTaskStyle : completedTaskStyle // ignore: cast_nullable_to_non_nullable
as String,timeFormat: null == timeFormat ? _self.timeFormat : timeFormat // ignore: cast_nullable_to_non_nullable
as String,startWeekOn: null == startWeekOn ? _self.startWeekOn : startWeekOn // ignore: cast_nullable_to_non_nullable
as String,additionalCalendar: null == additionalCalendar ? _self.additionalCalendar : additionalCalendar // ignore: cast_nullable_to_non_nullable
as String,showWeekNumbers: null == showWeekNumbers ? _self.showWeekNumbers : showWeekNumbers // ignore: cast_nullable_to_non_nullable
as bool,timeZoneEnabled: null == timeZoneEnabled ? _self.timeZoneEnabled : timeZoneEnabled // ignore: cast_nullable_to_non_nullable
as bool,tabBarOrder: null == tabBarOrder ? _self._tabBarOrder : tabBarOrder // ignore: cast_nullable_to_non_nullable
as List<String>,extra: null == extra ? _self._extra : extra // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc
mixin _$UserEntity {

 String get id; String get email; String get name; String? get avatarUrl; String get timezone; UserPreferencesEntity get preferences; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserEntityCopyWith<UserEntity> get copyWith => _$UserEntityCopyWithImpl<UserEntity>(this as UserEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UserEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.preferences, _this.preferences) || other.preferences == _this.preferences)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as UserEntity;
  return Object.hash(runtimeType,_this.id,_this.email,_this.name,_this.avatarUrl,_this.timezone,_this.preferences,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as UserEntity;
  return 'UserEntity(id: ${_this.id}, email: ${_this.email}, name: ${_this.name}, avatarUrl: ${_this.avatarUrl}, timezone: ${_this.timezone}, preferences: ${_this.preferences}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $UserEntityCopyWith<$Res>  {
  factory $UserEntityCopyWith(UserEntity value, $Res Function(UserEntity) _then) = _$UserEntityCopyWithImpl;
@useResult
$Res call({
 String id, String email, String name, String? avatarUrl, String timezone, UserPreferencesEntity preferences, DateTime? createdAt, DateTime? updatedAt
});


$UserPreferencesEntityCopyWith<$Res> get preferences;

}
/// @nodoc
class _$UserEntityCopyWithImpl<$Res>
    implements $UserEntityCopyWith<$Res> {
  _$UserEntityCopyWithImpl(this._self, this._then);

  final UserEntity _self;
  final $Res Function(UserEntity) _then;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? name = null,Object? avatarUrl = freezed,Object? timezone = null,Object? preferences = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(UserEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,preferences: null == preferences ? _self.preferences : preferences // ignore: cast_nullable_to_non_nullable
as UserPreferencesEntity,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserPreferencesEntityCopyWith<$Res> get preferences {
  
  return $UserPreferencesEntityCopyWith<$Res>(_self.preferences, (value) {
    return _then(_self.copyWith(preferences: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserEntity].
extension UserEntityPatterns on UserEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserEntity value)  $default,){
final _that = this;
switch (_that) {
case _UserEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserEntity value)?  $default,){
final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email,  String name,  String? avatarUrl,  String timezone,  UserPreferencesEntity preferences,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
return $default(_that.id,_that.email,_that.name,_that.avatarUrl,_that.timezone,_that.preferences,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email,  String name,  String? avatarUrl,  String timezone,  UserPreferencesEntity preferences,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _UserEntity():
return $default(_that.id,_that.email,_that.name,_that.avatarUrl,_that.timezone,_that.preferences,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email,  String name,  String? avatarUrl,  String timezone,  UserPreferencesEntity preferences,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
return $default(_that.id,_that.email,_that.name,_that.avatarUrl,_that.timezone,_that.preferences,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _UserEntity implements UserEntity {
  const _UserEntity({required this.id, required this.email, this.name = '', this.avatarUrl, this.timezone = 'UTC', this.preferences = const UserPreferencesEntity(), this.createdAt, this.updatedAt});
  

@override final  String id;
@override final  String email;
@override@JsonKey() final  String name;
@override final  String? avatarUrl;
@override@JsonKey() final  String timezone;
@override@JsonKey() final  UserPreferencesEntity preferences;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserEntityCopyWith<_UserEntity> get copyWith => __$UserEntityCopyWithImpl<_UserEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.name, name) || other.name == name)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.preferences, preferences) || other.preferences == preferences)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,email,name,avatarUrl,timezone,preferences,createdAt,updatedAt);
}

@override
String toString() {
    return 'UserEntity(id: $id, email: $email, name: $name, avatarUrl: $avatarUrl, timezone: $timezone, preferences: $preferences, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$UserEntityCopyWith<$Res> implements $UserEntityCopyWith<$Res> {
  factory _$UserEntityCopyWith(_UserEntity value, $Res Function(_UserEntity) _then) = __$UserEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String email, String name, String? avatarUrl, String timezone, UserPreferencesEntity preferences, DateTime? createdAt, DateTime? updatedAt
});


@override $UserPreferencesEntityCopyWith<$Res> get preferences;

}
/// @nodoc
class __$UserEntityCopyWithImpl<$Res>
    implements _$UserEntityCopyWith<$Res> {
  __$UserEntityCopyWithImpl(this._self, this._then);

  final _UserEntity _self;
  final $Res Function(_UserEntity) _then;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? name = null,Object? avatarUrl = freezed,Object? timezone = null,Object? preferences = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_UserEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,preferences: null == preferences ? _self.preferences : preferences // ignore: cast_nullable_to_non_nullable
as UserPreferencesEntity,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserPreferencesEntityCopyWith<$Res> get preferences {
  
  return $UserPreferencesEntityCopyWith<$Res>(_self.preferences, (value) {
    return _then(_self.copyWith(preferences: value));
  });
}
}

// dart format on
