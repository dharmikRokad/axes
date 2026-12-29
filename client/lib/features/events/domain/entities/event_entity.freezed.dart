// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SubtaskEntity {

 String get id; String get title; bool get isCompleted; int get sortOrder;
/// Create a copy of SubtaskEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubtaskEntityCopyWith<SubtaskEntity> get copyWith => _$SubtaskEntityCopyWithImpl<SubtaskEntity>(this as SubtaskEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SubtaskEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubtaskEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.isCompleted, _this.isCompleted) || other.isCompleted == _this.isCompleted)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder));
}


@override
int get hashCode {
  final _this = this as SubtaskEntity;
  return Object.hash(runtimeType,_this.id,_this.title,_this.isCompleted,_this.sortOrder);
}

@override
String toString() {
  final _this = this as SubtaskEntity;
  return 'SubtaskEntity(id: ${_this.id}, title: ${_this.title}, isCompleted: ${_this.isCompleted}, sortOrder: ${_this.sortOrder})';
}


}

/// @nodoc
abstract mixin class $SubtaskEntityCopyWith<$Res>  {
  factory $SubtaskEntityCopyWith(SubtaskEntity value, $Res Function(SubtaskEntity) _then) = _$SubtaskEntityCopyWithImpl;
@useResult
$Res call({
 String id, String title, bool isCompleted, int sortOrder
});




}
/// @nodoc
class _$SubtaskEntityCopyWithImpl<$Res>
    implements $SubtaskEntityCopyWith<$Res> {
  _$SubtaskEntityCopyWithImpl(this._self, this._then);

  final SubtaskEntity _self;
  final $Res Function(SubtaskEntity) _then;

/// Create a copy of SubtaskEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? isCompleted = null,Object? sortOrder = null,}) {
  return _then(SubtaskEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SubtaskEntity].
extension SubtaskEntityPatterns on SubtaskEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubtaskEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubtaskEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubtaskEntity value)  $default,){
final _that = this;
switch (_that) {
case _SubtaskEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubtaskEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SubtaskEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  bool isCompleted,  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubtaskEntity() when $default != null:
return $default(_that.id,_that.title,_that.isCompleted,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  bool isCompleted,  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _SubtaskEntity():
return $default(_that.id,_that.title,_that.isCompleted,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  bool isCompleted,  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _SubtaskEntity() when $default != null:
return $default(_that.id,_that.title,_that.isCompleted,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc


class _SubtaskEntity implements SubtaskEntity {
  const _SubtaskEntity({required this.id, required this.title, this.isCompleted = false, this.sortOrder = 0});
  

@override final  String id;
@override final  String title;
@override@JsonKey() final  bool isCompleted;
@override@JsonKey() final  int sortOrder;

/// Create a copy of SubtaskEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubtaskEntityCopyWith<_SubtaskEntity> get copyWith => __$SubtaskEntityCopyWithImpl<_SubtaskEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubtaskEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,isCompleted,sortOrder);
}

@override
String toString() {
    return 'SubtaskEntity(id: $id, title: $title, isCompleted: $isCompleted, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$SubtaskEntityCopyWith<$Res> implements $SubtaskEntityCopyWith<$Res> {
  factory _$SubtaskEntityCopyWith(_SubtaskEntity value, $Res Function(_SubtaskEntity) _then) = __$SubtaskEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, bool isCompleted, int sortOrder
});




}
/// @nodoc
class __$SubtaskEntityCopyWithImpl<$Res>
    implements _$SubtaskEntityCopyWith<$Res> {
  __$SubtaskEntityCopyWithImpl(this._self, this._then);

  final _SubtaskEntity _self;
  final $Res Function(_SubtaskEntity) _then;

/// Create a copy of SubtaskEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? isCompleted = null,Object? sortOrder = null,}) {
  return _then(_SubtaskEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$EventAttachmentEntity {

 String get id; String get name; String get url; String get mimeType; int? get sizeBytes;
/// Create a copy of EventAttachmentEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventAttachmentEntityCopyWith<EventAttachmentEntity> get copyWith => _$EventAttachmentEntityCopyWithImpl<EventAttachmentEntity>(this as EventAttachmentEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventAttachmentEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventAttachmentEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&(identical(other.sizeBytes, _this.sizeBytes) || other.sizeBytes == _this.sizeBytes));
}


@override
int get hashCode {
  final _this = this as EventAttachmentEntity;
  return Object.hash(runtimeType,_this.id,_this.name,_this.url,_this.mimeType,_this.sizeBytes);
}

@override
String toString() {
  final _this = this as EventAttachmentEntity;
  return 'EventAttachmentEntity(id: ${_this.id}, name: ${_this.name}, url: ${_this.url}, mimeType: ${_this.mimeType}, sizeBytes: ${_this.sizeBytes})';
}


}

/// @nodoc
abstract mixin class $EventAttachmentEntityCopyWith<$Res>  {
  factory $EventAttachmentEntityCopyWith(EventAttachmentEntity value, $Res Function(EventAttachmentEntity) _then) = _$EventAttachmentEntityCopyWithImpl;
@useResult
$Res call({
 String id, String name, String url, String mimeType, int? sizeBytes
});




}
/// @nodoc
class _$EventAttachmentEntityCopyWithImpl<$Res>
    implements $EventAttachmentEntityCopyWith<$Res> {
  _$EventAttachmentEntityCopyWithImpl(this._self, this._then);

  final EventAttachmentEntity _self;
  final $Res Function(EventAttachmentEntity) _then;

/// Create a copy of EventAttachmentEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? url = null,Object? mimeType = null,Object? sizeBytes = freezed,}) {
  return _then(EventAttachmentEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [EventAttachmentEntity].
extension EventAttachmentEntityPatterns on EventAttachmentEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventAttachmentEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventAttachmentEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventAttachmentEntity value)  $default,){
final _that = this;
switch (_that) {
case _EventAttachmentEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventAttachmentEntity value)?  $default,){
final _that = this;
switch (_that) {
case _EventAttachmentEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String url,  String mimeType,  int? sizeBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventAttachmentEntity() when $default != null:
return $default(_that.id,_that.name,_that.url,_that.mimeType,_that.sizeBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String url,  String mimeType,  int? sizeBytes)  $default,) {final _that = this;
switch (_that) {
case _EventAttachmentEntity():
return $default(_that.id,_that.name,_that.url,_that.mimeType,_that.sizeBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String url,  String mimeType,  int? sizeBytes)?  $default,) {final _that = this;
switch (_that) {
case _EventAttachmentEntity() when $default != null:
return $default(_that.id,_that.name,_that.url,_that.mimeType,_that.sizeBytes);case _:
  return null;

}
}

}

/// @nodoc


class _EventAttachmentEntity implements EventAttachmentEntity {
  const _EventAttachmentEntity({required this.id, required this.name, required this.url, this.mimeType = 'application/octet-stream', this.sizeBytes});
  

@override final  String id;
@override final  String name;
@override final  String url;
@override@JsonKey() final  String mimeType;
@override final  int? sizeBytes;

/// Create a copy of EventAttachmentEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventAttachmentEntityCopyWith<_EventAttachmentEntity> get copyWith => __$EventAttachmentEntityCopyWithImpl<_EventAttachmentEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventAttachmentEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,url,mimeType,sizeBytes);
}

@override
String toString() {
    return 'EventAttachmentEntity(id: $id, name: $name, url: $url, mimeType: $mimeType, sizeBytes: $sizeBytes)';
}


}

/// @nodoc
abstract mixin class _$EventAttachmentEntityCopyWith<$Res> implements $EventAttachmentEntityCopyWith<$Res> {
  factory _$EventAttachmentEntityCopyWith(_EventAttachmentEntity value, $Res Function(_EventAttachmentEntity) _then) = __$EventAttachmentEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String url, String mimeType, int? sizeBytes
});




}
/// @nodoc
class __$EventAttachmentEntityCopyWithImpl<$Res>
    implements _$EventAttachmentEntityCopyWith<$Res> {
  __$EventAttachmentEntityCopyWithImpl(this._self, this._then);

  final _EventAttachmentEntity _self;
  final $Res Function(_EventAttachmentEntity) _then;

/// Create a copy of EventAttachmentEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? url = null,Object? mimeType = null,Object? sizeBytes = freezed,}) {
  return _then(_EventAttachmentEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$EventEntity {

 String get id; String get ownerId; String get listId; String get title; EventType get type; EventPriority get priority; String get description; String get location; DateTime? get startDateTime; DateTime? get endDateTime; bool get hasTime; bool get allDay; String get timezone; bool get isCompleted; DateTime? get completedAt; List<String> get tags; List<SubtaskEntity> get subtasks; List<EventAttachmentEntity> get attachments; bool get isNote; String? get baseEventId; String? get recurrenceRule; bool get isException; DateTime? get recurrenceExceptionDate; List<Map<String, dynamic>> get reminders; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of EventEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventEntityCopyWith<EventEntity> get copyWith => _$EventEntityCopyWithImpl<EventEntity>(this as EventEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.ownerId, _this.ownerId) || other.ownerId == _this.ownerId)&&(identical(other.listId, _this.listId) || other.listId == _this.listId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.startDateTime, _this.startDateTime) || other.startDateTime == _this.startDateTime)&&(identical(other.endDateTime, _this.endDateTime) || other.endDateTime == _this.endDateTime)&&(identical(other.hasTime, _this.hasTime) || other.hasTime == _this.hasTime)&&(identical(other.allDay, _this.allDay) || other.allDay == _this.allDay)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.isCompleted, _this.isCompleted) || other.isCompleted == _this.isCompleted)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.subtasks, _this.subtasks)&&const DeepCollectionEquality().equals(other.attachments, _this.attachments)&&(identical(other.isNote, _this.isNote) || other.isNote == _this.isNote)&&(identical(other.baseEventId, _this.baseEventId) || other.baseEventId == _this.baseEventId)&&(identical(other.recurrenceRule, _this.recurrenceRule) || other.recurrenceRule == _this.recurrenceRule)&&(identical(other.isException, _this.isException) || other.isException == _this.isException)&&(identical(other.recurrenceExceptionDate, _this.recurrenceExceptionDate) || other.recurrenceExceptionDate == _this.recurrenceExceptionDate)&&const DeepCollectionEquality().equals(other.reminders, _this.reminders)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as EventEntity;
  return Object.hashAll([runtimeType,_this.id,_this.ownerId,_this.listId,_this.title,_this.type,_this.priority,_this.description,_this.location,_this.startDateTime,_this.endDateTime,_this.hasTime,_this.allDay,_this.timezone,_this.isCompleted,_this.completedAt,const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.subtasks),const DeepCollectionEquality().hash(_this.attachments),_this.isNote,_this.baseEventId,_this.recurrenceRule,_this.isException,_this.recurrenceExceptionDate,const DeepCollectionEquality().hash(_this.reminders),_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as EventEntity;
  return 'EventEntity(id: ${_this.id}, ownerId: ${_this.ownerId}, listId: ${_this.listId}, title: ${_this.title}, type: ${_this.type}, priority: ${_this.priority}, description: ${_this.description}, location: ${_this.location}, startDateTime: ${_this.startDateTime}, endDateTime: ${_this.endDateTime}, hasTime: ${_this.hasTime}, allDay: ${_this.allDay}, timezone: ${_this.timezone}, isCompleted: ${_this.isCompleted}, completedAt: ${_this.completedAt}, tags: ${_this.tags}, subtasks: ${_this.subtasks}, attachments: ${_this.attachments}, isNote: ${_this.isNote}, baseEventId: ${_this.baseEventId}, recurrenceRule: ${_this.recurrenceRule}, isException: ${_this.isException}, recurrenceExceptionDate: ${_this.recurrenceExceptionDate}, reminders: ${_this.reminders}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $EventEntityCopyWith<$Res>  {
  factory $EventEntityCopyWith(EventEntity value, $Res Function(EventEntity) _then) = _$EventEntityCopyWithImpl;
@useResult
$Res call({
 String id, String ownerId, String listId, String title, EventType type, EventPriority priority, String description, String location, DateTime? startDateTime, DateTime? endDateTime, bool hasTime, bool allDay, String timezone, bool isCompleted, DateTime? completedAt, List<String> tags, List<SubtaskEntity> subtasks, List<EventAttachmentEntity> attachments, bool isNote, String? baseEventId, String? recurrenceRule, bool isException, DateTime? recurrenceExceptionDate, List<Map<String, dynamic>> reminders, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$EventEntityCopyWithImpl<$Res>
    implements $EventEntityCopyWith<$Res> {
  _$EventEntityCopyWithImpl(this._self, this._then);

  final EventEntity _self;
  final $Res Function(EventEntity) _then;

/// Create a copy of EventEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ownerId = null,Object? listId = null,Object? title = null,Object? type = null,Object? priority = null,Object? description = null,Object? location = null,Object? startDateTime = freezed,Object? endDateTime = freezed,Object? hasTime = null,Object? allDay = null,Object? timezone = null,Object? isCompleted = null,Object? completedAt = freezed,Object? tags = null,Object? subtasks = null,Object? attachments = null,Object? isNote = null,Object? baseEventId = freezed,Object? recurrenceRule = freezed,Object? isException = null,Object? recurrenceExceptionDate = freezed,Object? reminders = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(EventEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,listId: null == listId ? _self.listId : listId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EventType,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as EventPriority,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,startDateTime: freezed == startDateTime ? _self.startDateTime : startDateTime // ignore: cast_nullable_to_non_nullable
as DateTime?,endDateTime: freezed == endDateTime ? _self.endDateTime : endDateTime // ignore: cast_nullable_to_non_nullable
as DateTime?,hasTime: null == hasTime ? _self.hasTime : hasTime // ignore: cast_nullable_to_non_nullable
as bool,allDay: null == allDay ? _self.allDay : allDay // ignore: cast_nullable_to_non_nullable
as bool,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,subtasks: null == subtasks ? _self.subtasks : subtasks // ignore: cast_nullable_to_non_nullable
as List<SubtaskEntity>,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<EventAttachmentEntity>,isNote: null == isNote ? _self.isNote : isNote // ignore: cast_nullable_to_non_nullable
as bool,baseEventId: freezed == baseEventId ? _self.baseEventId : baseEventId // ignore: cast_nullable_to_non_nullable
as String?,recurrenceRule: freezed == recurrenceRule ? _self.recurrenceRule : recurrenceRule // ignore: cast_nullable_to_non_nullable
as String?,isException: null == isException ? _self.isException : isException // ignore: cast_nullable_to_non_nullable
as bool,recurrenceExceptionDate: freezed == recurrenceExceptionDate ? _self.recurrenceExceptionDate : recurrenceExceptionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,reminders: null == reminders ? _self.reminders : reminders // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [EventEntity].
extension EventEntityPatterns on EventEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventEntity value)  $default,){
final _that = this;
switch (_that) {
case _EventEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventEntity value)?  $default,){
final _that = this;
switch (_that) {
case _EventEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String ownerId,  String listId,  String title,  EventType type,  EventPriority priority,  String description,  String location,  DateTime? startDateTime,  DateTime? endDateTime,  bool hasTime,  bool allDay,  String timezone,  bool isCompleted,  DateTime? completedAt,  List<String> tags,  List<SubtaskEntity> subtasks,  List<EventAttachmentEntity> attachments,  bool isNote,  String? baseEventId,  String? recurrenceRule,  bool isException,  DateTime? recurrenceExceptionDate,  List<Map<String, dynamic>> reminders,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventEntity() when $default != null:
return $default(_that.id,_that.ownerId,_that.listId,_that.title,_that.type,_that.priority,_that.description,_that.location,_that.startDateTime,_that.endDateTime,_that.hasTime,_that.allDay,_that.timezone,_that.isCompleted,_that.completedAt,_that.tags,_that.subtasks,_that.attachments,_that.isNote,_that.baseEventId,_that.recurrenceRule,_that.isException,_that.recurrenceExceptionDate,_that.reminders,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String ownerId,  String listId,  String title,  EventType type,  EventPriority priority,  String description,  String location,  DateTime? startDateTime,  DateTime? endDateTime,  bool hasTime,  bool allDay,  String timezone,  bool isCompleted,  DateTime? completedAt,  List<String> tags,  List<SubtaskEntity> subtasks,  List<EventAttachmentEntity> attachments,  bool isNote,  String? baseEventId,  String? recurrenceRule,  bool isException,  DateTime? recurrenceExceptionDate,  List<Map<String, dynamic>> reminders,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _EventEntity():
return $default(_that.id,_that.ownerId,_that.listId,_that.title,_that.type,_that.priority,_that.description,_that.location,_that.startDateTime,_that.endDateTime,_that.hasTime,_that.allDay,_that.timezone,_that.isCompleted,_that.completedAt,_that.tags,_that.subtasks,_that.attachments,_that.isNote,_that.baseEventId,_that.recurrenceRule,_that.isException,_that.recurrenceExceptionDate,_that.reminders,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String ownerId,  String listId,  String title,  EventType type,  EventPriority priority,  String description,  String location,  DateTime? startDateTime,  DateTime? endDateTime,  bool hasTime,  bool allDay,  String timezone,  bool isCompleted,  DateTime? completedAt,  List<String> tags,  List<SubtaskEntity> subtasks,  List<EventAttachmentEntity> attachments,  bool isNote,  String? baseEventId,  String? recurrenceRule,  bool isException,  DateTime? recurrenceExceptionDate,  List<Map<String, dynamic>> reminders,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _EventEntity() when $default != null:
return $default(_that.id,_that.ownerId,_that.listId,_that.title,_that.type,_that.priority,_that.description,_that.location,_that.startDateTime,_that.endDateTime,_that.hasTime,_that.allDay,_that.timezone,_that.isCompleted,_that.completedAt,_that.tags,_that.subtasks,_that.attachments,_that.isNote,_that.baseEventId,_that.recurrenceRule,_that.isException,_that.recurrenceExceptionDate,_that.reminders,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _EventEntity implements EventEntity {
  const _EventEntity({required this.id, required this.ownerId, required this.listId, required this.title, this.type = EventType.event, this.priority = EventPriority.none, this.description = '', this.location = '', this.startDateTime, this.endDateTime, this.hasTime = false, this.allDay = false, this.timezone = 'UTC', this.isCompleted = false, this.completedAt,  List<String> tags = const [],  List<SubtaskEntity> subtasks = const [],  List<EventAttachmentEntity> attachments = const [], this.isNote = false, this.baseEventId, this.recurrenceRule, this.isException = false, this.recurrenceExceptionDate,  List<Map<String, dynamic>> reminders = const [], this.createdAt, this.updatedAt}): _tags = tags,_subtasks = subtasks,_attachments = attachments,_reminders = reminders;
  

@override final  String id;
@override final  String ownerId;
@override final  String listId;
@override final  String title;
@override@JsonKey() final  EventType type;
@override@JsonKey() final  EventPriority priority;
@override@JsonKey() final  String description;
@override@JsonKey() final  String location;
@override final  DateTime? startDateTime;
@override final  DateTime? endDateTime;
@override@JsonKey() final  bool hasTime;
@override@JsonKey() final  bool allDay;
@override@JsonKey() final  String timezone;
@override@JsonKey() final  bool isCompleted;
@override final  DateTime? completedAt;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<SubtaskEntity> _subtasks;
@override@JsonKey() List<SubtaskEntity> get subtasks {
  if (_subtasks is EqualUnmodifiableListView) return _subtasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subtasks);
}

 final  List<EventAttachmentEntity> _attachments;
@override@JsonKey() List<EventAttachmentEntity> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}

@override@JsonKey() final  bool isNote;
@override final  String? baseEventId;
@override final  String? recurrenceRule;
@override@JsonKey() final  bool isException;
@override final  DateTime? recurrenceExceptionDate;
 final  List<Map<String, dynamic>> _reminders;
@override@JsonKey() List<Map<String, dynamic>> get reminders {
  if (_reminders is EqualUnmodifiableListView) return _reminders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reminders);
}

@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of EventEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventEntityCopyWith<_EventEntity> get copyWith => __$EventEntityCopyWithImpl<_EventEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.listId, listId) || other.listId == listId)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.description, description) || other.description == description)&&(identical(other.location, location) || other.location == location)&&(identical(other.startDateTime, startDateTime) || other.startDateTime == startDateTime)&&(identical(other.endDateTime, endDateTime) || other.endDateTime == endDateTime)&&(identical(other.hasTime, hasTime) || other.hasTime == hasTime)&&(identical(other.allDay, allDay) || other.allDay == allDay)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.subtasks, _subtasks)&&const DeepCollectionEquality().equals(other.attachments, _attachments)&&(identical(other.isNote, isNote) || other.isNote == isNote)&&(identical(other.baseEventId, baseEventId) || other.baseEventId == baseEventId)&&(identical(other.recurrenceRule, recurrenceRule) || other.recurrenceRule == recurrenceRule)&&(identical(other.isException, isException) || other.isException == isException)&&(identical(other.recurrenceExceptionDate, recurrenceExceptionDate) || other.recurrenceExceptionDate == recurrenceExceptionDate)&&const DeepCollectionEquality().equals(other.reminders, _reminders)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,id,ownerId,listId,title,type,priority,description,location,startDateTime,endDateTime,hasTime,allDay,timezone,isCompleted,completedAt,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_subtasks),const DeepCollectionEquality().hash(_attachments),isNote,baseEventId,recurrenceRule,isException,recurrenceExceptionDate,const DeepCollectionEquality().hash(_reminders),createdAt,updatedAt]);
}

@override
String toString() {
    return 'EventEntity(id: $id, ownerId: $ownerId, listId: $listId, title: $title, type: $type, priority: $priority, description: $description, location: $location, startDateTime: $startDateTime, endDateTime: $endDateTime, hasTime: $hasTime, allDay: $allDay, timezone: $timezone, isCompleted: $isCompleted, completedAt: $completedAt, tags: $tags, subtasks: $subtasks, attachments: $attachments, isNote: $isNote, baseEventId: $baseEventId, recurrenceRule: $recurrenceRule, isException: $isException, recurrenceExceptionDate: $recurrenceExceptionDate, reminders: $reminders, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$EventEntityCopyWith<$Res> implements $EventEntityCopyWith<$Res> {
  factory _$EventEntityCopyWith(_EventEntity value, $Res Function(_EventEntity) _then) = __$EventEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String ownerId, String listId, String title, EventType type, EventPriority priority, String description, String location, DateTime? startDateTime, DateTime? endDateTime, bool hasTime, bool allDay, String timezone, bool isCompleted, DateTime? completedAt, List<String> tags, List<SubtaskEntity> subtasks, List<EventAttachmentEntity> attachments, bool isNote, String? baseEventId, String? recurrenceRule, bool isException, DateTime? recurrenceExceptionDate, List<Map<String, dynamic>> reminders, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$EventEntityCopyWithImpl<$Res>
    implements _$EventEntityCopyWith<$Res> {
  __$EventEntityCopyWithImpl(this._self, this._then);

  final _EventEntity _self;
  final $Res Function(_EventEntity) _then;

/// Create a copy of EventEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ownerId = null,Object? listId = null,Object? title = null,Object? type = null,Object? priority = null,Object? description = null,Object? location = null,Object? startDateTime = freezed,Object? endDateTime = freezed,Object? hasTime = null,Object? allDay = null,Object? timezone = null,Object? isCompleted = null,Object? completedAt = freezed,Object? tags = null,Object? subtasks = null,Object? attachments = null,Object? isNote = null,Object? baseEventId = freezed,Object? recurrenceRule = freezed,Object? isException = null,Object? recurrenceExceptionDate = freezed,Object? reminders = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_EventEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,listId: null == listId ? _self.listId : listId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EventType,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as EventPriority,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,startDateTime: freezed == startDateTime ? _self.startDateTime : startDateTime // ignore: cast_nullable_to_non_nullable
as DateTime?,endDateTime: freezed == endDateTime ? _self.endDateTime : endDateTime // ignore: cast_nullable_to_non_nullable
as DateTime?,hasTime: null == hasTime ? _self.hasTime : hasTime // ignore: cast_nullable_to_non_nullable
as bool,allDay: null == allDay ? _self.allDay : allDay // ignore: cast_nullable_to_non_nullable
as bool,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,subtasks: null == subtasks ? _self._subtasks : subtasks // ignore: cast_nullable_to_non_nullable
as List<SubtaskEntity>,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<EventAttachmentEntity>,isNote: null == isNote ? _self.isNote : isNote // ignore: cast_nullable_to_non_nullable
as bool,baseEventId: freezed == baseEventId ? _self.baseEventId : baseEventId // ignore: cast_nullable_to_non_nullable
as String?,recurrenceRule: freezed == recurrenceRule ? _self.recurrenceRule : recurrenceRule // ignore: cast_nullable_to_non_nullable
as String?,isException: null == isException ? _self.isException : isException // ignore: cast_nullable_to_non_nullable
as bool,recurrenceExceptionDate: freezed == recurrenceExceptionDate ? _self.recurrenceExceptionDate : recurrenceExceptionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,reminders: null == reminders ? _self._reminders : reminders // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
