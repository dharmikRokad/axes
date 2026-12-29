// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'countdown.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Countdown {
  @JsonKey(name: '_id')
  String get id;
  String get ownerId;
  String get name;
  DateTime get targetDate;
  DateTime get createdAt;
  DateTime get updatedAt;
  String get icon;
  String get color;
  CountdownType get type;
  TimerMode get timerMode;
  String? get repeatRule;
  List<Map<String, dynamic>> get reminders;
  bool get constantReminder;
  bool get showAge;
  String get showInSmartList;

  /// Create a copy of Countdown
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CountdownCopyWith<Countdown> get copyWith =>
      _$CountdownCopyWithImpl<Countdown>(this as Countdown, _$identity);

  /// Serializes this Countdown to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Countdown &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.targetDate, targetDate) ||
                other.targetDate == targetDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.timerMode, timerMode) ||
                other.timerMode == timerMode) &&
            (identical(other.repeatRule, repeatRule) ||
                other.repeatRule == repeatRule) &&
            const DeepCollectionEquality().equals(other.reminders, reminders) &&
            (identical(other.constantReminder, constantReminder) ||
                other.constantReminder == constantReminder) &&
            (identical(other.showAge, showAge) || other.showAge == showAge) &&
            (identical(other.showInSmartList, showInSmartList) ||
                other.showInSmartList == showInSmartList));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      ownerId,
      name,
      targetDate,
      createdAt,
      updatedAt,
      icon,
      color,
      type,
      timerMode,
      repeatRule,
      const DeepCollectionEquality().hash(reminders),
      constantReminder,
      showAge,
      showInSmartList);

  @override
  String toString() {
    return 'Countdown(id: $id, ownerId: $ownerId, name: $name, targetDate: $targetDate, createdAt: $createdAt, updatedAt: $updatedAt, icon: $icon, color: $color, type: $type, timerMode: $timerMode, repeatRule: $repeatRule, reminders: $reminders, constantReminder: $constantReminder, showAge: $showAge, showInSmartList: $showInSmartList)';
  }
}

/// @nodoc
abstract mixin class $CountdownCopyWith<$Res> {
  factory $CountdownCopyWith(Countdown value, $Res Function(Countdown) _then) =
      _$CountdownCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String ownerId,
      String name,
      DateTime targetDate,
      DateTime createdAt,
      DateTime updatedAt,
      String icon,
      String color,
      CountdownType type,
      TimerMode timerMode,
      String? repeatRule,
      List<Map<String, dynamic>> reminders,
      bool constantReminder,
      bool showAge,
      String showInSmartList});
}

/// @nodoc
class _$CountdownCopyWithImpl<$Res> implements $CountdownCopyWith<$Res> {
  _$CountdownCopyWithImpl(this._self, this._then);

  final Countdown _self;
  final $Res Function(Countdown) _then;

  /// Create a copy of Countdown
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ownerId = null,
    Object? name = null,
    Object? targetDate = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? icon = null,
    Object? color = null,
    Object? type = null,
    Object? timerMode = null,
    Object? repeatRule = freezed,
    Object? reminders = null,
    Object? constantReminder = null,
    Object? showAge = null,
    Object? showInSmartList = null,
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
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      targetDate: null == targetDate
          ? _self.targetDate
          : targetDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      icon: null == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
      color: null == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as CountdownType,
      timerMode: null == timerMode
          ? _self.timerMode
          : timerMode // ignore: cast_nullable_to_non_nullable
              as TimerMode,
      repeatRule: freezed == repeatRule
          ? _self.repeatRule
          : repeatRule // ignore: cast_nullable_to_non_nullable
              as String?,
      reminders: null == reminders
          ? _self.reminders
          : reminders // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      constantReminder: null == constantReminder
          ? _self.constantReminder
          : constantReminder // ignore: cast_nullable_to_non_nullable
              as bool,
      showAge: null == showAge
          ? _self.showAge
          : showAge // ignore: cast_nullable_to_non_nullable
              as bool,
      showInSmartList: null == showInSmartList
          ? _self.showInSmartList
          : showInSmartList // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [Countdown].
extension CountdownPatterns on Countdown {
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
    TResult Function(_Countdown value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Countdown() when $default != null:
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
    TResult Function(_Countdown value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Countdown():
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
    TResult? Function(_Countdown value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Countdown() when $default != null:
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
            String name,
            DateTime targetDate,
            DateTime createdAt,
            DateTime updatedAt,
            String icon,
            String color,
            CountdownType type,
            TimerMode timerMode,
            String? repeatRule,
            List<Map<String, dynamic>> reminders,
            bool constantReminder,
            bool showAge,
            String showInSmartList)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Countdown() when $default != null:
        return $default(
            _that.id,
            _that.ownerId,
            _that.name,
            _that.targetDate,
            _that.createdAt,
            _that.updatedAt,
            _that.icon,
            _that.color,
            _that.type,
            _that.timerMode,
            _that.repeatRule,
            _that.reminders,
            _that.constantReminder,
            _that.showAge,
            _that.showInSmartList);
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
            String name,
            DateTime targetDate,
            DateTime createdAt,
            DateTime updatedAt,
            String icon,
            String color,
            CountdownType type,
            TimerMode timerMode,
            String? repeatRule,
            List<Map<String, dynamic>> reminders,
            bool constantReminder,
            bool showAge,
            String showInSmartList)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Countdown():
        return $default(
            _that.id,
            _that.ownerId,
            _that.name,
            _that.targetDate,
            _that.createdAt,
            _that.updatedAt,
            _that.icon,
            _that.color,
            _that.type,
            _that.timerMode,
            _that.repeatRule,
            _that.reminders,
            _that.constantReminder,
            _that.showAge,
            _that.showInSmartList);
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
            String name,
            DateTime targetDate,
            DateTime createdAt,
            DateTime updatedAt,
            String icon,
            String color,
            CountdownType type,
            TimerMode timerMode,
            String? repeatRule,
            List<Map<String, dynamic>> reminders,
            bool constantReminder,
            bool showAge,
            String showInSmartList)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Countdown() when $default != null:
        return $default(
            _that.id,
            _that.ownerId,
            _that.name,
            _that.targetDate,
            _that.createdAt,
            _that.updatedAt,
            _that.icon,
            _that.color,
            _that.type,
            _that.timerMode,
            _that.repeatRule,
            _that.reminders,
            _that.constantReminder,
            _that.showAge,
            _that.showInSmartList);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Countdown implements Countdown {
  const _Countdown(
      {@JsonKey(name: '_id') required this.id,
      required this.ownerId,
      required this.name,
      required this.targetDate,
      required this.createdAt,
      required this.updatedAt,
      this.icon = 'hourglass',
      this.color = '#3B82F6',
      this.type = CountdownType.countdown,
      this.timerMode = TimerMode.countdown,
      this.repeatRule,
      final List<Map<String, dynamic>> reminders = const [],
      this.constantReminder = false,
      this.showAge = false,
      this.showInSmartList = 'on_the_day'})
      : _reminders = reminders;
  factory _Countdown.fromJson(Map<String, dynamic> json) =>
      _$CountdownFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  final String ownerId;
  @override
  final String name;
  @override
  final DateTime targetDate;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  @JsonKey()
  final String icon;
  @override
  @JsonKey()
  final String color;
  @override
  @JsonKey()
  final CountdownType type;
  @override
  @JsonKey()
  final TimerMode timerMode;
  @override
  final String? repeatRule;
  final List<Map<String, dynamic>> _reminders;
  @override
  @JsonKey()
  List<Map<String, dynamic>> get reminders {
    if (_reminders is EqualUnmodifiableListView) return _reminders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reminders);
  }

  @override
  @JsonKey()
  final bool constantReminder;
  @override
  @JsonKey()
  final bool showAge;
  @override
  @JsonKey()
  final String showInSmartList;

  /// Create a copy of Countdown
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CountdownCopyWith<_Countdown> get copyWith =>
      __$CountdownCopyWithImpl<_Countdown>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CountdownToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Countdown &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.targetDate, targetDate) ||
                other.targetDate == targetDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.timerMode, timerMode) ||
                other.timerMode == timerMode) &&
            (identical(other.repeatRule, repeatRule) ||
                other.repeatRule == repeatRule) &&
            const DeepCollectionEquality()
                .equals(other._reminders, _reminders) &&
            (identical(other.constantReminder, constantReminder) ||
                other.constantReminder == constantReminder) &&
            (identical(other.showAge, showAge) || other.showAge == showAge) &&
            (identical(other.showInSmartList, showInSmartList) ||
                other.showInSmartList == showInSmartList));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      ownerId,
      name,
      targetDate,
      createdAt,
      updatedAt,
      icon,
      color,
      type,
      timerMode,
      repeatRule,
      const DeepCollectionEquality().hash(_reminders),
      constantReminder,
      showAge,
      showInSmartList);

  @override
  String toString() {
    return 'Countdown(id: $id, ownerId: $ownerId, name: $name, targetDate: $targetDate, createdAt: $createdAt, updatedAt: $updatedAt, icon: $icon, color: $color, type: $type, timerMode: $timerMode, repeatRule: $repeatRule, reminders: $reminders, constantReminder: $constantReminder, showAge: $showAge, showInSmartList: $showInSmartList)';
  }
}

/// @nodoc
abstract mixin class _$CountdownCopyWith<$Res>
    implements $CountdownCopyWith<$Res> {
  factory _$CountdownCopyWith(
          _Countdown value, $Res Function(_Countdown) _then) =
      __$CountdownCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String ownerId,
      String name,
      DateTime targetDate,
      DateTime createdAt,
      DateTime updatedAt,
      String icon,
      String color,
      CountdownType type,
      TimerMode timerMode,
      String? repeatRule,
      List<Map<String, dynamic>> reminders,
      bool constantReminder,
      bool showAge,
      String showInSmartList});
}

/// @nodoc
class __$CountdownCopyWithImpl<$Res> implements _$CountdownCopyWith<$Res> {
  __$CountdownCopyWithImpl(this._self, this._then);

  final _Countdown _self;
  final $Res Function(_Countdown) _then;

  /// Create a copy of Countdown
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? ownerId = null,
    Object? name = null,
    Object? targetDate = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? icon = null,
    Object? color = null,
    Object? type = null,
    Object? timerMode = null,
    Object? repeatRule = freezed,
    Object? reminders = null,
    Object? constantReminder = null,
    Object? showAge = null,
    Object? showInSmartList = null,
  }) {
    return _then(_Countdown(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _self.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      targetDate: null == targetDate
          ? _self.targetDate
          : targetDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      icon: null == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
      color: null == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as CountdownType,
      timerMode: null == timerMode
          ? _self.timerMode
          : timerMode // ignore: cast_nullable_to_non_nullable
              as TimerMode,
      repeatRule: freezed == repeatRule
          ? _self.repeatRule
          : repeatRule // ignore: cast_nullable_to_non_nullable
              as String?,
      reminders: null == reminders
          ? _self._reminders
          : reminders // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
      constantReminder: null == constantReminder
          ? _self.constantReminder
          : constantReminder // ignore: cast_nullable_to_non_nullable
              as bool,
      showAge: null == showAge
          ? _self.showAge
          : showAge // ignore: cast_nullable_to_non_nullable
              as bool,
      showInSmartList: null == showInSmartList
          ? _self.showInSmartList
          : showInSmartList // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
