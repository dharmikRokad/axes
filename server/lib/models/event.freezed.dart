// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Subtask {
  String get id;
  String get title;
  bool get isCompleted;
  int get sortOrder;

  /// Create a copy of Subtask
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubtaskCopyWith<Subtask> get copyWith =>
      _$SubtaskCopyWithImpl<Subtask>(this as Subtask, _$identity);

  /// Serializes this Subtask to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Subtask &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, isCompleted, sortOrder);

  @override
  String toString() {
    return 'Subtask(id: $id, title: $title, isCompleted: $isCompleted, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class $SubtaskCopyWith<$Res> {
  factory $SubtaskCopyWith(Subtask value, $Res Function(Subtask) _then) =
      _$SubtaskCopyWithImpl;
  @useResult
  $Res call({String id, String title, bool isCompleted, int sortOrder});
}

/// @nodoc
class _$SubtaskCopyWithImpl<$Res> implements $SubtaskCopyWith<$Res> {
  _$SubtaskCopyWithImpl(this._self, this._then);

  final Subtask _self;
  final $Res Function(Subtask) _then;

  /// Create a copy of Subtask
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? isCompleted = null,
    Object? sortOrder = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      isCompleted: null == isCompleted
          ? _self.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      sortOrder: null == sortOrder
          ? _self.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [Subtask].
extension SubtaskPatterns on Subtask {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Subtask value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Subtask() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Subtask value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Subtask():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Subtask value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Subtask() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(String id, String title, bool isCompleted, int sortOrder)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Subtask() when $default != null:
        return $default(
            _that.id, _that.title, _that.isCompleted, _that.sortOrder);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(String id, String title, bool isCompleted, int sortOrder)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Subtask():
        return $default(
            _that.id, _that.title, _that.isCompleted, _that.sortOrder);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(String id, String title, bool isCompleted, int sortOrder)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Subtask() when $default != null:
        return $default(
            _that.id, _that.title, _that.isCompleted, _that.sortOrder);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Subtask implements Subtask {
  const _Subtask(
      {required this.id,
      required this.title,
      this.isCompleted = false,
      this.sortOrder = 0});
  factory _Subtask.fromJson(Map<String, dynamic> json) =>
      _$SubtaskFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  @JsonKey()
  final bool isCompleted;
  @override
  @JsonKey()
  final int sortOrder;

  /// Create a copy of Subtask
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubtaskCopyWith<_Subtask> get copyWith =>
      __$SubtaskCopyWithImpl<_Subtask>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SubtaskToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Subtask &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, isCompleted, sortOrder);

  @override
  String toString() {
    return 'Subtask(id: $id, title: $title, isCompleted: $isCompleted, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class _$SubtaskCopyWith<$Res> implements $SubtaskCopyWith<$Res> {
  factory _$SubtaskCopyWith(_Subtask value, $Res Function(_Subtask) _then) =
      __$SubtaskCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String title, bool isCompleted, int sortOrder});
}

/// @nodoc
class __$SubtaskCopyWithImpl<$Res> implements _$SubtaskCopyWith<$Res> {
  __$SubtaskCopyWithImpl(this._self, this._then);

  final _Subtask _self;
  final $Res Function(_Subtask) _then;

  /// Create a copy of Subtask
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? isCompleted = null,
    Object? sortOrder = null,
  }) {
    return _then(_Subtask(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      isCompleted: null == isCompleted
          ? _self.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      sortOrder: null == sortOrder
          ? _self.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
mixin _$EventAttachment {
  String get id;
  String get name;
  String get url;
  String get mimeType;
  int? get sizeBytes;

  /// Create a copy of EventAttachment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EventAttachmentCopyWith<EventAttachment> get copyWith =>
      _$EventAttachmentCopyWithImpl<EventAttachment>(
          this as EventAttachment, _$identity);

  /// Serializes this EventAttachment to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EventAttachment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, url, mimeType, sizeBytes);

  @override
  String toString() {
    return 'EventAttachment(id: $id, name: $name, url: $url, mimeType: $mimeType, sizeBytes: $sizeBytes)';
  }
}

/// @nodoc
abstract mixin class $EventAttachmentCopyWith<$Res> {
  factory $EventAttachmentCopyWith(
          EventAttachment value, $Res Function(EventAttachment) _then) =
      _$EventAttachmentCopyWithImpl;
  @useResult
  $Res call(
      {String id, String name, String url, String mimeType, int? sizeBytes});
}

/// @nodoc
class _$EventAttachmentCopyWithImpl<$Res>
    implements $EventAttachmentCopyWith<$Res> {
  _$EventAttachmentCopyWithImpl(this._self, this._then);

  final EventAttachment _self;
  final $Res Function(EventAttachment) _then;

  /// Create a copy of EventAttachment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? url = null,
    Object? mimeType = null,
    Object? sizeBytes = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _self.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
      mimeType: null == mimeType
          ? _self.mimeType
          : mimeType // ignore: cast_nullable_to_non_nullable
              as String,
      sizeBytes: freezed == sizeBytes
          ? _self.sizeBytes
          : sizeBytes // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// Adds pattern-matching-related methods to [EventAttachment].
extension EventAttachmentPatterns on EventAttachment {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_EventAttachment value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EventAttachment() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_EventAttachment value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventAttachment():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_EventAttachment value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventAttachment() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(String id, String name, String url, String mimeType,
            int? sizeBytes)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EventAttachment() when $default != null:
        return $default(
            _that.id, _that.name, _that.url, _that.mimeType, _that.sizeBytes);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id, String name, String url, String mimeType, int? sizeBytes)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventAttachment():
        return $default(
            _that.id, _that.name, _that.url, _that.mimeType, _that.sizeBytes);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(String id, String name, String url, String mimeType,
            int? sizeBytes)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventAttachment() when $default != null:
        return $default(
            _that.id, _that.name, _that.url, _that.mimeType, _that.sizeBytes);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _EventAttachment implements EventAttachment {
  const _EventAttachment(
      {required this.id,
      required this.name,
      required this.url,
      this.mimeType = 'application/octet-stream',
      this.sizeBytes});
  factory _EventAttachment.fromJson(Map<String, dynamic> json) =>
      _$EventAttachmentFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String url;
  @override
  @JsonKey()
  final String mimeType;
  @override
  final int? sizeBytes;

  /// Create a copy of EventAttachment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EventAttachmentCopyWith<_EventAttachment> get copyWith =>
      __$EventAttachmentCopyWithImpl<_EventAttachment>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$EventAttachmentToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EventAttachment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, url, mimeType, sizeBytes);

  @override
  String toString() {
    return 'EventAttachment(id: $id, name: $name, url: $url, mimeType: $mimeType, sizeBytes: $sizeBytes)';
  }
}

/// @nodoc
abstract mixin class _$EventAttachmentCopyWith<$Res>
    implements $EventAttachmentCopyWith<$Res> {
  factory _$EventAttachmentCopyWith(
          _EventAttachment value, $Res Function(_EventAttachment) _then) =
      __$EventAttachmentCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id, String name, String url, String mimeType, int? sizeBytes});
}

/// @nodoc
class __$EventAttachmentCopyWithImpl<$Res>
    implements _$EventAttachmentCopyWith<$Res> {
  __$EventAttachmentCopyWithImpl(this._self, this._then);

  final _EventAttachment _self;
  final $Res Function(_EventAttachment) _then;

  /// Create a copy of EventAttachment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? url = null,
    Object? mimeType = null,
    Object? sizeBytes = freezed,
  }) {
    return _then(_EventAttachment(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _self.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
      mimeType: null == mimeType
          ? _self.mimeType
          : mimeType // ignore: cast_nullable_to_non_nullable
              as String,
      sizeBytes: freezed == sizeBytes
          ? _self.sizeBytes
          : sizeBytes // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
mixin _$Event {
  @JsonKey(name: '_id')
  String get id;
  String get ownerId;
  String get listId;
  String get title;
  DateTime get createdAt;
  DateTime get updatedAt;
  EventType get type;
  EventPriority get priority;
  String get description;
  String get location;
  DateTime? get startDateTime;
  DateTime? get endDateTime;
  bool get hasTime;
  bool get allDay;
  String get timezone;
  bool get isCompleted;
  DateTime? get completedAt;
  List<String> get tags;
  List<Subtask> get subtasks;
  List<EventAttachment> get attachments;
  bool get isNote;
  String? get baseEventId;
  String? get recurrenceRule;
  bool get isException;
  DateTime? get recurrenceExceptionDate;
  List<Map<String, dynamic>> get reminders;
  DateTime? get deletedAt;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EventCopyWith<Event> get copyWith =>
      _$EventCopyWithImpl<Event>(this as Event, _$identity);

  /// Serializes this Event to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Event &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.listId, listId) || other.listId == listId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.startDateTime, startDateTime) ||
                other.startDateTime == startDateTime) &&
            (identical(other.endDateTime, endDateTime) ||
                other.endDateTime == endDateTime) &&
            (identical(other.hasTime, hasTime) || other.hasTime == hasTime) &&
            (identical(other.allDay, allDay) || other.allDay == allDay) &&
            (identical(other.timezone, timezone) ||
                other.timezone == timezone) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            const DeepCollectionEquality().equals(other.tags, tags) &&
            const DeepCollectionEquality().equals(other.subtasks, subtasks) &&
            const DeepCollectionEquality()
                .equals(other.attachments, attachments) &&
            (identical(other.isNote, isNote) || other.isNote == isNote) &&
            (identical(other.baseEventId, baseEventId) ||
                other.baseEventId == baseEventId) &&
            (identical(other.recurrenceRule, recurrenceRule) ||
                other.recurrenceRule == recurrenceRule) &&
            (identical(other.isException, isException) ||
                other.isException == isException) &&
            (identical(
                    other.recurrenceExceptionDate, recurrenceExceptionDate) ||
                other.recurrenceExceptionDate == recurrenceExceptionDate) &&
            const DeepCollectionEquality().equals(other.reminders, reminders) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        ownerId,
        listId,
        title,
        createdAt,
        updatedAt,
        type,
        priority,
        description,
        location,
        startDateTime,
        endDateTime,
        hasTime,
        allDay,
        timezone,
        isCompleted,
        completedAt,
        const DeepCollectionEquality().hash(tags),
        const DeepCollectionEquality().hash(subtasks),
        const DeepCollectionEquality().hash(attachments),
        isNote,
        baseEventId,
        recurrenceRule,
        isException,
        recurrenceExceptionDate,
        const DeepCollectionEquality().hash(reminders),
        deletedAt
      ]);

  @override
  String toString() {
    return 'Event(id: $id, ownerId: $ownerId, listId: $listId, title: $title, createdAt: $createdAt, updatedAt: $updatedAt, type: $type, priority: $priority, description: $description, location: $location, startDateTime: $startDateTime, endDateTime: $endDateTime, hasTime: $hasTime, allDay: $allDay, timezone: $timezone, isCompleted: $isCompleted, completedAt: $completedAt, tags: $tags, subtasks: $subtasks, attachments: $attachments, isNote: $isNote, baseEventId: $baseEventId, recurrenceRule: $recurrenceRule, isException: $isException, recurrenceExceptionDate: $recurrenceExceptionDate, reminders: $reminders, deletedAt: $deletedAt)';
  }
}

/// @nodoc
abstract mixin class $EventCopyWith<$Res> {
  factory $EventCopyWith(Event value, $Res Function(Event) _then) =
      _$EventCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String ownerId,
      String listId,
      String title,
      DateTime createdAt,
      DateTime updatedAt,
      EventType type,
      EventPriority priority,
      String description,
      String location,
      DateTime? startDateTime,
      DateTime? endDateTime,
      bool hasTime,
      bool allDay,
      String timezone,
      bool isCompleted,
      DateTime? completedAt,
      List<String> tags,
      List<Subtask> subtasks,
      List<EventAttachment> attachments,
      bool isNote,
      String? baseEventId,
      String? recurrenceRule,
      bool isException,
      DateTime? recurrenceExceptionDate,
      List<Map<String, dynamic>> reminders,
      DateTime? deletedAt});
}

/// @nodoc
class _$EventCopyWithImpl<$Res> implements $EventCopyWith<$Res> {
  _$EventCopyWithImpl(this._self, this._then);

  final Event _self;
  final $Res Function(Event) _then;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ownerId = null,
    Object? listId = null,
    Object? title = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? type = null,
    Object? priority = null,
    Object? description = null,
    Object? location = null,
    Object? startDateTime = freezed,
    Object? endDateTime = freezed,
    Object? hasTime = null,
    Object? allDay = null,
    Object? timezone = null,
    Object? isCompleted = null,
    Object? completedAt = freezed,
    Object? tags = null,
    Object? subtasks = null,
    Object? attachments = null,
    Object? isNote = null,
    Object? baseEventId = freezed,
    Object? recurrenceRule = freezed,
    Object? isException = null,
    Object? recurrenceExceptionDate = freezed,
    Object? reminders = null,
    Object? deletedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _self.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      listId: null == listId
          ? _self.listId
          : listId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as EventType,
      priority: null == priority
          ? _self.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as EventPriority,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      startDateTime: freezed == startDateTime
          ? _self.startDateTime
          : startDateTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDateTime: freezed == endDateTime
          ? _self.endDateTime
          : endDateTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      hasTime: null == hasTime
          ? _self.hasTime
          : hasTime // ignore: cast_nullable_to_non_nullable
              as bool,
      allDay: null == allDay
          ? _self.allDay
          : allDay // ignore: cast_nullable_to_non_nullable
              as bool,
      timezone: null == timezone
          ? _self.timezone
          : timezone // ignore: cast_nullable_to_non_nullable
              as String,
      isCompleted: null == isCompleted
          ? _self.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      completedAt: freezed == completedAt
          ? _self.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      tags: null == tags
          ? _self.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      subtasks: null == subtasks
          ? _self.subtasks
          : subtasks // ignore: cast_nullable_to_non_nullable
              as List<Subtask>,
      attachments: null == attachments
          ? _self.attachments
          : attachments // ignore: cast_nullable_to_non_nullable
              as List<EventAttachment>,
      isNote: null == isNote
          ? _self.isNote
          : isNote // ignore: cast_nullable_to_non_nullable
              as bool,
      baseEventId: freezed == baseEventId
          ? _self.baseEventId
          : baseEventId // ignore: cast_nullable_to_non_nullable
              as String?,
      recurrenceRule: freezed == recurrenceRule
          ? _self.recurrenceRule
          : recurrenceRule // ignore: cast_nullable_to_non_nullable
              as String?,
      isException: null == isException
          ? _self.isException
          : isException // ignore: cast_nullable_to_non_nullable
              as bool,
      recurrenceExceptionDate: freezed == recurrenceExceptionDate
          ? _self.recurrenceExceptionDate
          : recurrenceExceptionDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      reminders: null == reminders
          ? _self.reminders
          : reminders // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      deletedAt: freezed == deletedAt
          ? _self.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Event].
extension EventPatterns on Event {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Event value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Event() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Event value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Event():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Event value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Event() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: '_id') String id,
            String ownerId,
            String listId,
            String title,
            DateTime createdAt,
            DateTime updatedAt,
            EventType type,
            EventPriority priority,
            String description,
            String location,
            DateTime? startDateTime,
            DateTime? endDateTime,
            bool hasTime,
            bool allDay,
            String timezone,
            bool isCompleted,
            DateTime? completedAt,
            List<String> tags,
            List<Subtask> subtasks,
            List<EventAttachment> attachments,
            bool isNote,
            String? baseEventId,
            String? recurrenceRule,
            bool isException,
            DateTime? recurrenceExceptionDate,
            List<Map<String, dynamic>> reminders,
            DateTime? deletedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Event() when $default != null:
        return $default(
            _that.id,
            _that.ownerId,
            _that.listId,
            _that.title,
            _that.createdAt,
            _that.updatedAt,
            _that.type,
            _that.priority,
            _that.description,
            _that.location,
            _that.startDateTime,
            _that.endDateTime,
            _that.hasTime,
            _that.allDay,
            _that.timezone,
            _that.isCompleted,
            _that.completedAt,
            _that.tags,
            _that.subtasks,
            _that.attachments,
            _that.isNote,
            _that.baseEventId,
            _that.recurrenceRule,
            _that.isException,
            _that.recurrenceExceptionDate,
            _that.reminders,
            _that.deletedAt);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: '_id') String id,
            String ownerId,
            String listId,
            String title,
            DateTime createdAt,
            DateTime updatedAt,
            EventType type,
            EventPriority priority,
            String description,
            String location,
            DateTime? startDateTime,
            DateTime? endDateTime,
            bool hasTime,
            bool allDay,
            String timezone,
            bool isCompleted,
            DateTime? completedAt,
            List<String> tags,
            List<Subtask> subtasks,
            List<EventAttachment> attachments,
            bool isNote,
            String? baseEventId,
            String? recurrenceRule,
            bool isException,
            DateTime? recurrenceExceptionDate,
            List<Map<String, dynamic>> reminders,
            DateTime? deletedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Event():
        return $default(
            _that.id,
            _that.ownerId,
            _that.listId,
            _that.title,
            _that.createdAt,
            _that.updatedAt,
            _that.type,
            _that.priority,
            _that.description,
            _that.location,
            _that.startDateTime,
            _that.endDateTime,
            _that.hasTime,
            _that.allDay,
            _that.timezone,
            _that.isCompleted,
            _that.completedAt,
            _that.tags,
            _that.subtasks,
            _that.attachments,
            _that.isNote,
            _that.baseEventId,
            _that.recurrenceRule,
            _that.isException,
            _that.recurrenceExceptionDate,
            _that.reminders,
            _that.deletedAt);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            @JsonKey(name: '_id') String id,
            String ownerId,
            String listId,
            String title,
            DateTime createdAt,
            DateTime updatedAt,
            EventType type,
            EventPriority priority,
            String description,
            String location,
            DateTime? startDateTime,
            DateTime? endDateTime,
            bool hasTime,
            bool allDay,
            String timezone,
            bool isCompleted,
            DateTime? completedAt,
            List<String> tags,
            List<Subtask> subtasks,
            List<EventAttachment> attachments,
            bool isNote,
            String? baseEventId,
            String? recurrenceRule,
            bool isException,
            DateTime? recurrenceExceptionDate,
            List<Map<String, dynamic>> reminders,
            DateTime? deletedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Event() when $default != null:
        return $default(
            _that.id,
            _that.ownerId,
            _that.listId,
            _that.title,
            _that.createdAt,
            _that.updatedAt,
            _that.type,
            _that.priority,
            _that.description,
            _that.location,
            _that.startDateTime,
            _that.endDateTime,
            _that.hasTime,
            _that.allDay,
            _that.timezone,
            _that.isCompleted,
            _that.completedAt,
            _that.tags,
            _that.subtasks,
            _that.attachments,
            _that.isNote,
            _that.baseEventId,
            _that.recurrenceRule,
            _that.isException,
            _that.recurrenceExceptionDate,
            _that.reminders,
            _that.deletedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Event implements Event {
  const _Event(
      {@JsonKey(name: '_id') required this.id,
      required this.ownerId,
      required this.listId,
      required this.title,
      required this.createdAt,
      required this.updatedAt,
      this.type = EventType.event,
      this.priority = EventPriority.none,
      this.description = '',
      this.location = '',
      this.startDateTime,
      this.endDateTime,
      this.hasTime = false,
      this.allDay = false,
      this.timezone = 'UTC',
      this.isCompleted = false,
      this.completedAt,
      final List<String> tags = const [],
      final List<Subtask> subtasks = const [],
      final List<EventAttachment> attachments = const [],
      this.isNote = false,
      this.baseEventId,
      this.recurrenceRule,
      this.isException = false,
      this.recurrenceExceptionDate,
      final List<Map<String, dynamic>> reminders = const [],
      this.deletedAt})
      : _tags = tags,
        _subtasks = subtasks,
        _attachments = attachments,
        _reminders = reminders;
  factory _Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  final String ownerId;
  @override
  final String listId;
  @override
  final String title;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  @JsonKey()
  final EventType type;
  @override
  @JsonKey()
  final EventPriority priority;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String location;
  @override
  final DateTime? startDateTime;
  @override
  final DateTime? endDateTime;
  @override
  @JsonKey()
  final bool hasTime;
  @override
  @JsonKey()
  final bool allDay;
  @override
  @JsonKey()
  final String timezone;
  @override
  @JsonKey()
  final bool isCompleted;
  @override
  final DateTime? completedAt;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  final List<Subtask> _subtasks;
  @override
  @JsonKey()
  List<Subtask> get subtasks {
    if (_subtasks is EqualUnmodifiableListView) return _subtasks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subtasks);
  }

  final List<EventAttachment> _attachments;
  @override
  @JsonKey()
  List<EventAttachment> get attachments {
    if (_attachments is EqualUnmodifiableListView) return _attachments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attachments);
  }

  @override
  @JsonKey()
  final bool isNote;
  @override
  final String? baseEventId;
  @override
  final String? recurrenceRule;
  @override
  @JsonKey()
  final bool isException;
  @override
  final DateTime? recurrenceExceptionDate;
  final List<Map<String, dynamic>> _reminders;
  @override
  @JsonKey()
  List<Map<String, dynamic>> get reminders {
    if (_reminders is EqualUnmodifiableListView) return _reminders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reminders);
  }

  @override
  final DateTime? deletedAt;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EventCopyWith<_Event> get copyWith =>
      __$EventCopyWithImpl<_Event>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$EventToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Event &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.listId, listId) || other.listId == listId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.startDateTime, startDateTime) ||
                other.startDateTime == startDateTime) &&
            (identical(other.endDateTime, endDateTime) ||
                other.endDateTime == endDateTime) &&
            (identical(other.hasTime, hasTime) || other.hasTime == hasTime) &&
            (identical(other.allDay, allDay) || other.allDay == allDay) &&
            (identical(other.timezone, timezone) ||
                other.timezone == timezone) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            const DeepCollectionEquality().equals(other._subtasks, _subtasks) &&
            const DeepCollectionEquality()
                .equals(other._attachments, _attachments) &&
            (identical(other.isNote, isNote) || other.isNote == isNote) &&
            (identical(other.baseEventId, baseEventId) ||
                other.baseEventId == baseEventId) &&
            (identical(other.recurrenceRule, recurrenceRule) ||
                other.recurrenceRule == recurrenceRule) &&
            (identical(other.isException, isException) ||
                other.isException == isException) &&
            (identical(
                    other.recurrenceExceptionDate, recurrenceExceptionDate) ||
                other.recurrenceExceptionDate == recurrenceExceptionDate) &&
            const DeepCollectionEquality()
                .equals(other._reminders, _reminders) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        ownerId,
        listId,
        title,
        createdAt,
        updatedAt,
        type,
        priority,
        description,
        location,
        startDateTime,
        endDateTime,
        hasTime,
        allDay,
        timezone,
        isCompleted,
        completedAt,
        const DeepCollectionEquality().hash(_tags),
        const DeepCollectionEquality().hash(_subtasks),
        const DeepCollectionEquality().hash(_attachments),
        isNote,
        baseEventId,
        recurrenceRule,
        isException,
        recurrenceExceptionDate,
        const DeepCollectionEquality().hash(_reminders),
        deletedAt
      ]);

  @override
  String toString() {
    return 'Event(id: $id, ownerId: $ownerId, listId: $listId, title: $title, createdAt: $createdAt, updatedAt: $updatedAt, type: $type, priority: $priority, description: $description, location: $location, startDateTime: $startDateTime, endDateTime: $endDateTime, hasTime: $hasTime, allDay: $allDay, timezone: $timezone, isCompleted: $isCompleted, completedAt: $completedAt, tags: $tags, subtasks: $subtasks, attachments: $attachments, isNote: $isNote, baseEventId: $baseEventId, recurrenceRule: $recurrenceRule, isException: $isException, recurrenceExceptionDate: $recurrenceExceptionDate, reminders: $reminders, deletedAt: $deletedAt)';
  }
}

/// @nodoc
abstract mixin class _$EventCopyWith<$Res> implements $EventCopyWith<$Res> {
  factory _$EventCopyWith(_Event value, $Res Function(_Event) _then) =
      __$EventCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String ownerId,
      String listId,
      String title,
      DateTime createdAt,
      DateTime updatedAt,
      EventType type,
      EventPriority priority,
      String description,
      String location,
      DateTime? startDateTime,
      DateTime? endDateTime,
      bool hasTime,
      bool allDay,
      String timezone,
      bool isCompleted,
      DateTime? completedAt,
      List<String> tags,
      List<Subtask> subtasks,
      List<EventAttachment> attachments,
      bool isNote,
      String? baseEventId,
      String? recurrenceRule,
      bool isException,
      DateTime? recurrenceExceptionDate,
      List<Map<String, dynamic>> reminders,
      DateTime? deletedAt});
}

/// @nodoc
class __$EventCopyWithImpl<$Res> implements _$EventCopyWith<$Res> {
  __$EventCopyWithImpl(this._self, this._then);

  final _Event _self;
  final $Res Function(_Event) _then;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? ownerId = null,
    Object? listId = null,
    Object? title = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? type = null,
    Object? priority = null,
    Object? description = null,
    Object? location = null,
    Object? startDateTime = freezed,
    Object? endDateTime = freezed,
    Object? hasTime = null,
    Object? allDay = null,
    Object? timezone = null,
    Object? isCompleted = null,
    Object? completedAt = freezed,
    Object? tags = null,
    Object? subtasks = null,
    Object? attachments = null,
    Object? isNote = null,
    Object? baseEventId = freezed,
    Object? recurrenceRule = freezed,
    Object? isException = null,
    Object? recurrenceExceptionDate = freezed,
    Object? reminders = null,
    Object? deletedAt = freezed,
  }) {
    return _then(_Event(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _self.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      listId: null == listId
          ? _self.listId
          : listId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as EventType,
      priority: null == priority
          ? _self.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as EventPriority,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      startDateTime: freezed == startDateTime
          ? _self.startDateTime
          : startDateTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDateTime: freezed == endDateTime
          ? _self.endDateTime
          : endDateTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      hasTime: null == hasTime
          ? _self.hasTime
          : hasTime // ignore: cast_nullable_to_non_nullable
              as bool,
      allDay: null == allDay
          ? _self.allDay
          : allDay // ignore: cast_nullable_to_non_nullable
              as bool,
      timezone: null == timezone
          ? _self.timezone
          : timezone // ignore: cast_nullable_to_non_nullable
              as String,
      isCompleted: null == isCompleted
          ? _self.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      completedAt: freezed == completedAt
          ? _self.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      tags: null == tags
          ? _self._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      subtasks: null == subtasks
          ? _self._subtasks
          : subtasks // ignore: cast_nullable_to_non_nullable
              as List<Subtask>,
      attachments: null == attachments
          ? _self._attachments
          : attachments // ignore: cast_nullable_to_non_nullable
              as List<EventAttachment>,
      isNote: null == isNote
          ? _self.isNote
          : isNote // ignore: cast_nullable_to_non_nullable
              as bool,
      baseEventId: freezed == baseEventId
          ? _self.baseEventId
          : baseEventId // ignore: cast_nullable_to_non_nullable
              as String?,
      recurrenceRule: freezed == recurrenceRule
          ? _self.recurrenceRule
          : recurrenceRule // ignore: cast_nullable_to_non_nullable
              as String?,
      isException: null == isException
          ? _self.isException
          : isException // ignore: cast_nullable_to_non_nullable
              as bool,
      recurrenceExceptionDate: freezed == recurrenceExceptionDate
          ? _self.recurrenceExceptionDate
          : recurrenceExceptionDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      reminders: null == reminders
          ? _self._reminders
          : reminders // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      deletedAt: freezed == deletedAt
          ? _self.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
