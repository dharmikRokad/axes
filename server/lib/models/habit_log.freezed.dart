// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HabitLog {
  @JsonKey(name: '_id')
  String get id;
  String get habitId;
  String get ownerId;
  String get dateKey;
  DateTime get createdAt;
  DateTime get updatedAt;
  double get value;
  bool get completed;
  String get note;

  /// Create a copy of HabitLog
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HabitLogCopyWith<HabitLog> get copyWith =>
      _$HabitLogCopyWithImpl<HabitLog>(this as HabitLog, _$identity);

  /// Serializes this HabitLog to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HabitLog &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.habitId, habitId) || other.habitId == habitId) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.dateKey, dateKey) || other.dateKey == dateKey) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.completed, completed) ||
                other.completed == completed) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, habitId, ownerId, dateKey,
      createdAt, updatedAt, value, completed, note);

  @override
  String toString() {
    return 'HabitLog(id: $id, habitId: $habitId, ownerId: $ownerId, dateKey: $dateKey, createdAt: $createdAt, updatedAt: $updatedAt, value: $value, completed: $completed, note: $note)';
  }
}

/// @nodoc
abstract mixin class $HabitLogCopyWith<$Res> {
  factory $HabitLogCopyWith(HabitLog value, $Res Function(HabitLog) _then) =
      _$HabitLogCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String habitId,
      String ownerId,
      String dateKey,
      DateTime createdAt,
      DateTime updatedAt,
      double value,
      bool completed,
      String note});
}

/// @nodoc
class _$HabitLogCopyWithImpl<$Res> implements $HabitLogCopyWith<$Res> {
  _$HabitLogCopyWithImpl(this._self, this._then);

  final HabitLog _self;
  final $Res Function(HabitLog) _then;

  /// Create a copy of HabitLog
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? habitId = null,
    Object? ownerId = null,
    Object? dateKey = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? value = null,
    Object? completed = null,
    Object? note = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      habitId: null == habitId
          ? _self.habitId
          : habitId // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _self.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      dateKey: null == dateKey
          ? _self.dateKey
          : dateKey // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      value: null == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      completed: null == completed
          ? _self.completed
          : completed // ignore: cast_nullable_to_non_nullable
              as bool,
      note: null == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [HabitLog].
extension HabitLogPatterns on HabitLog {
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
    TResult Function(_HabitLog value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HabitLog() when $default != null:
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
    TResult Function(_HabitLog value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HabitLog():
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
    TResult? Function(_HabitLog value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HabitLog() when $default != null:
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
            String habitId,
            String ownerId,
            String dateKey,
            DateTime createdAt,
            DateTime updatedAt,
            double value,
            bool completed,
            String note)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HabitLog() when $default != null:
        return $default(
            _that.id,
            _that.habitId,
            _that.ownerId,
            _that.dateKey,
            _that.createdAt,
            _that.updatedAt,
            _that.value,
            _that.completed,
            _that.note);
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
            String habitId,
            String ownerId,
            String dateKey,
            DateTime createdAt,
            DateTime updatedAt,
            double value,
            bool completed,
            String note)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HabitLog():
        return $default(
            _that.id,
            _that.habitId,
            _that.ownerId,
            _that.dateKey,
            _that.createdAt,
            _that.updatedAt,
            _that.value,
            _that.completed,
            _that.note);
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
            String habitId,
            String ownerId,
            String dateKey,
            DateTime createdAt,
            DateTime updatedAt,
            double value,
            bool completed,
            String note)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HabitLog() when $default != null:
        return $default(
            _that.id,
            _that.habitId,
            _that.ownerId,
            _that.dateKey,
            _that.createdAt,
            _that.updatedAt,
            _that.value,
            _that.completed,
            _that.note);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _HabitLog implements HabitLog {
  const _HabitLog(
      {@JsonKey(name: '_id') required this.id,
      required this.habitId,
      required this.ownerId,
      required this.dateKey,
      required this.createdAt,
      required this.updatedAt,
      this.value = 0,
      this.completed = false,
      this.note = ''});
  factory _HabitLog.fromJson(Map<String, dynamic> json) =>
      _$HabitLogFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  final String habitId;
  @override
  final String ownerId;
  @override
  final String dateKey;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  @JsonKey()
  final double value;
  @override
  @JsonKey()
  final bool completed;
  @override
  @JsonKey()
  final String note;

  /// Create a copy of HabitLog
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$HabitLogCopyWith<_HabitLog> get copyWith =>
      __$HabitLogCopyWithImpl<_HabitLog>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$HabitLogToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _HabitLog &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.habitId, habitId) || other.habitId == habitId) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.dateKey, dateKey) || other.dateKey == dateKey) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.completed, completed) ||
                other.completed == completed) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, habitId, ownerId, dateKey,
      createdAt, updatedAt, value, completed, note);

  @override
  String toString() {
    return 'HabitLog(id: $id, habitId: $habitId, ownerId: $ownerId, dateKey: $dateKey, createdAt: $createdAt, updatedAt: $updatedAt, value: $value, completed: $completed, note: $note)';
  }
}

/// @nodoc
abstract mixin class _$HabitLogCopyWith<$Res>
    implements $HabitLogCopyWith<$Res> {
  factory _$HabitLogCopyWith(_HabitLog value, $Res Function(_HabitLog) _then) =
      __$HabitLogCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String habitId,
      String ownerId,
      String dateKey,
      DateTime createdAt,
      DateTime updatedAt,
      double value,
      bool completed,
      String note});
}

/// @nodoc
class __$HabitLogCopyWithImpl<$Res> implements _$HabitLogCopyWith<$Res> {
  __$HabitLogCopyWithImpl(this._self, this._then);

  final _HabitLog _self;
  final $Res Function(_HabitLog) _then;

  /// Create a copy of HabitLog
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? habitId = null,
    Object? ownerId = null,
    Object? dateKey = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? value = null,
    Object? completed = null,
    Object? note = null,
  }) {
    return _then(_HabitLog(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      habitId: null == habitId
          ? _self.habitId
          : habitId // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _self.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      dateKey: null == dateKey
          ? _self.dateKey
          : dateKey // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      value: null == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      completed: null == completed
          ? _self.completed
          : completed // ignore: cast_nullable_to_non_nullable
              as bool,
      note: null == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
