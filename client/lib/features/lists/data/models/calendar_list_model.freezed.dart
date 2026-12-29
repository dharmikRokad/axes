// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calendar_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CalendarListModel {

@JsonKey(name: '_id') String get id; String get ownerId; String get name; String get color; String get icon; ListViewType get viewType; bool get isInbox; bool get showInCalendar; int get sortOrder; int get incompleteCount; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of CalendarListModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarListModelCopyWith<CalendarListModel> get copyWith => _$CalendarListModelCopyWithImpl<CalendarListModel>(this as CalendarListModel, _$identity);

  /// Serializes this CalendarListModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CalendarListModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarListModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.ownerId, _this.ownerId) || other.ownerId == _this.ownerId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.viewType, _this.viewType) || other.viewType == _this.viewType)&&(identical(other.isInbox, _this.isInbox) || other.isInbox == _this.isInbox)&&(identical(other.showInCalendar, _this.showInCalendar) || other.showInCalendar == _this.showInCalendar)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder)&&(identical(other.incompleteCount, _this.incompleteCount) || other.incompleteCount == _this.incompleteCount)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CalendarListModel;
  return Object.hash(runtimeType,_this.id,_this.ownerId,_this.name,_this.color,_this.icon,_this.viewType,_this.isInbox,_this.showInCalendar,_this.sortOrder,_this.incompleteCount,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as CalendarListModel;
  return 'CalendarListModel(id: ${_this.id}, ownerId: ${_this.ownerId}, name: ${_this.name}, color: ${_this.color}, icon: ${_this.icon}, viewType: ${_this.viewType}, isInbox: ${_this.isInbox}, showInCalendar: ${_this.showInCalendar}, sortOrder: ${_this.sortOrder}, incompleteCount: ${_this.incompleteCount}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $CalendarListModelCopyWith<$Res>  {
  factory $CalendarListModelCopyWith(CalendarListModel value, $Res Function(CalendarListModel) _then) = _$CalendarListModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id') String id, String ownerId, String name, String color, String icon, ListViewType viewType, bool isInbox, bool showInCalendar, int sortOrder, int incompleteCount, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$CalendarListModelCopyWithImpl<$Res>
    implements $CalendarListModelCopyWith<$Res> {
  _$CalendarListModelCopyWithImpl(this._self, this._then);

  final CalendarListModel _self;
  final $Res Function(CalendarListModel) _then;

/// Create a copy of CalendarListModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ownerId = null,Object? name = null,Object? color = null,Object? icon = null,Object? viewType = null,Object? isInbox = null,Object? showInCalendar = null,Object? sortOrder = null,Object? incompleteCount = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(CalendarListModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,viewType: null == viewType ? _self.viewType : viewType // ignore: cast_nullable_to_non_nullable
as ListViewType,isInbox: null == isInbox ? _self.isInbox : isInbox // ignore: cast_nullable_to_non_nullable
as bool,showInCalendar: null == showInCalendar ? _self.showInCalendar : showInCalendar // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,incompleteCount: null == incompleteCount ? _self.incompleteCount : incompleteCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarListModel].
extension CalendarListModelPatterns on CalendarListModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarListModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarListModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarListModel value)  $default,){
final _that = this;
switch (_that) {
case _CalendarListModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarListModel value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarListModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String ownerId,  String name,  String color,  String icon,  ListViewType viewType,  bool isInbox,  bool showInCalendar,  int sortOrder,  int incompleteCount,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarListModel() when $default != null:
return $default(_that.id,_that.ownerId,_that.name,_that.color,_that.icon,_that.viewType,_that.isInbox,_that.showInCalendar,_that.sortOrder,_that.incompleteCount,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String ownerId,  String name,  String color,  String icon,  ListViewType viewType,  bool isInbox,  bool showInCalendar,  int sortOrder,  int incompleteCount,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CalendarListModel():
return $default(_that.id,_that.ownerId,_that.name,_that.color,_that.icon,_that.viewType,_that.isInbox,_that.showInCalendar,_that.sortOrder,_that.incompleteCount,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id')  String id,  String ownerId,  String name,  String color,  String icon,  ListViewType viewType,  bool isInbox,  bool showInCalendar,  int sortOrder,  int incompleteCount,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CalendarListModel() when $default != null:
return $default(_that.id,_that.ownerId,_that.name,_that.color,_that.icon,_that.viewType,_that.isInbox,_that.showInCalendar,_that.sortOrder,_that.incompleteCount,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalendarListModel extends CalendarListModel {
  const _CalendarListModel({@JsonKey(name: '_id') required this.id, required this.ownerId, required this.name, this.color = '#3B82F6', this.icon = 'list', this.viewType = ListViewType.list, this.isInbox = false, this.showInCalendar = true, this.sortOrder = 0, this.incompleteCount = 0, this.createdAt, this.updatedAt}): super._();
  factory _CalendarListModel.fromJson(Map<String, dynamic> json) => _$CalendarListModelFromJson(json);

@override@JsonKey(name: '_id') final  String id;
@override final  String ownerId;
@override final  String name;
@override@JsonKey() final  String color;
@override@JsonKey() final  String icon;
@override@JsonKey() final  ListViewType viewType;
@override@JsonKey() final  bool isInbox;
@override@JsonKey() final  bool showInCalendar;
@override@JsonKey() final  int sortOrder;
@override@JsonKey() final  int incompleteCount;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of CalendarListModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarListModelCopyWith<_CalendarListModel> get copyWith => __$CalendarListModelCopyWithImpl<_CalendarListModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalendarListModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarListModel&&(identical(other.id, id) || other.id == id)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.viewType, viewType) || other.viewType == viewType)&&(identical(other.isInbox, isInbox) || other.isInbox == isInbox)&&(identical(other.showInCalendar, showInCalendar) || other.showInCalendar == showInCalendar)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.incompleteCount, incompleteCount) || other.incompleteCount == incompleteCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,ownerId,name,color,icon,viewType,isInbox,showInCalendar,sortOrder,incompleteCount,createdAt,updatedAt);
}

@override
String toString() {
    return 'CalendarListModel(id: $id, ownerId: $ownerId, name: $name, color: $color, icon: $icon, viewType: $viewType, isInbox: $isInbox, showInCalendar: $showInCalendar, sortOrder: $sortOrder, incompleteCount: $incompleteCount, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CalendarListModelCopyWith<$Res> implements $CalendarListModelCopyWith<$Res> {
  factory _$CalendarListModelCopyWith(_CalendarListModel value, $Res Function(_CalendarListModel) _then) = __$CalendarListModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id') String id, String ownerId, String name, String color, String icon, ListViewType viewType, bool isInbox, bool showInCalendar, int sortOrder, int incompleteCount, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$CalendarListModelCopyWithImpl<$Res>
    implements _$CalendarListModelCopyWith<$Res> {
  __$CalendarListModelCopyWithImpl(this._self, this._then);

  final _CalendarListModel _self;
  final $Res Function(_CalendarListModel) _then;

/// Create a copy of CalendarListModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ownerId = null,Object? name = null,Object? color = null,Object? icon = null,Object? viewType = null,Object? isInbox = null,Object? showInCalendar = null,Object? sortOrder = null,Object? incompleteCount = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_CalendarListModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,viewType: null == viewType ? _self.viewType : viewType // ignore: cast_nullable_to_non_nullable
as ListViewType,isInbox: null == isInbox ? _self.isInbox : isInbox // ignore: cast_nullable_to_non_nullable
as bool,showInCalendar: null == showInCalendar ? _self.showInCalendar : showInCalendar // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,incompleteCount: null == incompleteCount ? _self.incompleteCount : incompleteCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
