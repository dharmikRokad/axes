// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HabitGoal {
  HabitGoalType get type;
  double get targetAmount;
  String get unit;
  HabitCheckingMode get checkingMode;
  double get recordStep;

  /// Create a copy of HabitGoal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HabitGoalCopyWith<HabitGoal> get copyWith =>
      _$HabitGoalCopyWithImpl<HabitGoal>(this as HabitGoal, _$identity);

  /// Serializes this HabitGoal to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HabitGoal &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.targetAmount, targetAmount) ||
                other.targetAmount == targetAmount) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.checkingMode, checkingMode) ||
                other.checkingMode == checkingMode) &&
            (identical(other.recordStep, recordStep) ||
                other.recordStep == recordStep));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, type, targetAmount, unit, checkingMode, recordStep);

  @override
  String toString() {
    return 'HabitGoal(type: $type, targetAmount: $targetAmount, unit: $unit, checkingMode: $checkingMode, recordStep: $recordStep)';
  }
}

/// @nodoc
abstract mixin class $HabitGoalCopyWith<$Res> {
  factory $HabitGoalCopyWith(HabitGoal value, $Res Function(HabitGoal) _then) =
      _$HabitGoalCopyWithImpl;
  @useResult
  $Res call(
      {HabitGoalType type,
      double targetAmount,
      String unit,
      HabitCheckingMode checkingMode,
      double recordStep});
}

/// @nodoc
class _$HabitGoalCopyWithImpl<$Res> implements $HabitGoalCopyWith<$Res> {
  _$HabitGoalCopyWithImpl(this._self, this._then);

  final HabitGoal _self;
  final $Res Function(HabitGoal) _then;

  /// Create a copy of HabitGoal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? targetAmount = null,
    Object? unit = null,
    Object? checkingMode = null,
    Object? recordStep = null,
  }) {
    return _then(_self.copyWith(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as HabitGoalType,
      targetAmount: null == targetAmount
          ? _self.targetAmount
          : targetAmount // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _self.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      checkingMode: null == checkingMode
          ? _self.checkingMode
          : checkingMode // ignore: cast_nullable_to_non_nullable
              as HabitCheckingMode,
      recordStep: null == recordStep
          ? _self.recordStep
          : recordStep // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [HabitGoal].
extension HabitGoalPatterns on HabitGoal {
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
    TResult Function(_HabitGoal value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HabitGoal() when $default != null:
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
    TResult Function(_HabitGoal value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HabitGoal():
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
    TResult? Function(_HabitGoal value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HabitGoal() when $default != null:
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
    TResult Function(HabitGoalType type, double targetAmount, String unit,
            HabitCheckingMode checkingMode, double recordStep)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HabitGoal() when $default != null:
        return $default(_that.type, _that.targetAmount, _that.unit,
            _that.checkingMode, _that.recordStep);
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
    TResult Function(HabitGoalType type, double targetAmount, String unit,
            HabitCheckingMode checkingMode, double recordStep)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HabitGoal():
        return $default(_that.type, _that.targetAmount, _that.unit,
            _that.checkingMode, _that.recordStep);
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
    TResult? Function(HabitGoalType type, double targetAmount, String unit,
            HabitCheckingMode checkingMode, double recordStep)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HabitGoal() when $default != null:
        return $default(_that.type, _that.targetAmount, _that.unit,
            _that.checkingMode, _that.recordStep);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _HabitGoal implements HabitGoal {
  const _HabitGoal(
      {this.type = HabitGoalType.achieveAll,
      this.targetAmount = 1,
      this.unit = 'Count',
      this.checkingMode = HabitCheckingMode.auto,
      this.recordStep = 1});
  factory _HabitGoal.fromJson(Map<String, dynamic> json) =>
      _$HabitGoalFromJson(json);

  @override
  @JsonKey()
  final HabitGoalType type;
  @override
  @JsonKey()
  final double targetAmount;
  @override
  @JsonKey()
  final String unit;
  @override
  @JsonKey()
  final HabitCheckingMode checkingMode;
  @override
  @JsonKey()
  final double recordStep;

  /// Create a copy of HabitGoal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$HabitGoalCopyWith<_HabitGoal> get copyWith =>
      __$HabitGoalCopyWithImpl<_HabitGoal>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$HabitGoalToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _HabitGoal &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.targetAmount, targetAmount) ||
                other.targetAmount == targetAmount) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.checkingMode, checkingMode) ||
                other.checkingMode == checkingMode) &&
            (identical(other.recordStep, recordStep) ||
                other.recordStep == recordStep));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, type, targetAmount, unit, checkingMode, recordStep);

  @override
  String toString() {
    return 'HabitGoal(type: $type, targetAmount: $targetAmount, unit: $unit, checkingMode: $checkingMode, recordStep: $recordStep)';
  }
}

/// @nodoc
abstract mixin class _$HabitGoalCopyWith<$Res>
    implements $HabitGoalCopyWith<$Res> {
  factory _$HabitGoalCopyWith(
          _HabitGoal value, $Res Function(_HabitGoal) _then) =
      __$HabitGoalCopyWithImpl;
  @override
  @useResult
  $Res call(
      {HabitGoalType type,
      double targetAmount,
      String unit,
      HabitCheckingMode checkingMode,
      double recordStep});
}

/// @nodoc
class __$HabitGoalCopyWithImpl<$Res> implements _$HabitGoalCopyWith<$Res> {
  __$HabitGoalCopyWithImpl(this._self, this._then);

  final _HabitGoal _self;
  final $Res Function(_HabitGoal) _then;

  /// Create a copy of HabitGoal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? type = null,
    Object? targetAmount = null,
    Object? unit = null,
    Object? checkingMode = null,
    Object? recordStep = null,
  }) {
    return _then(_HabitGoal(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as HabitGoalType,
      targetAmount: null == targetAmount
          ? _self.targetAmount
          : targetAmount // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _self.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      checkingMode: null == checkingMode
          ? _self.checkingMode
          : checkingMode // ignore: cast_nullable_to_non_nullable
              as HabitCheckingMode,
      recordStep: null == recordStep
          ? _self.recordStep
          : recordStep // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
mixin _$Habit {
  @JsonKey(name: '_id')
  String get id;
  String get ownerId;
  String get name;
  DateTime get startDate;
  DateTime get createdAt;
  DateTime get updatedAt;
  String get description;
  String get icon;
  String get color;
  String get section;
  HabitFrequencyType get frequencyType;
  List<int> get weekDays;
  int get intervalDays;
  int get weeklyTarget;
  int? get goalDays;
  HabitGoal get goal;
  List<String> get reminders;
  bool get constantReminder;
  bool get autoPopupLog;
  bool get showInCalendar;
  bool get archived;
  int get sortOrder;

  /// Create a copy of Habit
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HabitCopyWith<Habit> get copyWith =>
      _$HabitCopyWithImpl<Habit>(this as Habit, _$identity);

  /// Serializes this Habit to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Habit &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.section, section) || other.section == section) &&
            (identical(other.frequencyType, frequencyType) ||
                other.frequencyType == frequencyType) &&
            const DeepCollectionEquality().equals(other.weekDays, weekDays) &&
            (identical(other.intervalDays, intervalDays) ||
                other.intervalDays == intervalDays) &&
            (identical(other.weeklyTarget, weeklyTarget) ||
                other.weeklyTarget == weeklyTarget) &&
            (identical(other.goalDays, goalDays) ||
                other.goalDays == goalDays) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            const DeepCollectionEquality().equals(other.reminders, reminders) &&
            (identical(other.constantReminder, constantReminder) ||
                other.constantReminder == constantReminder) &&
            (identical(other.autoPopupLog, autoPopupLog) ||
                other.autoPopupLog == autoPopupLog) &&
            (identical(other.showInCalendar, showInCalendar) ||
                other.showInCalendar == showInCalendar) &&
            (identical(other.archived, archived) ||
                other.archived == archived) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        ownerId,
        name,
        startDate,
        createdAt,
        updatedAt,
        description,
        icon,
        color,
        section,
        frequencyType,
        const DeepCollectionEquality().hash(weekDays),
        intervalDays,
        weeklyTarget,
        goalDays,
        goal,
        const DeepCollectionEquality().hash(reminders),
        constantReminder,
        autoPopupLog,
        showInCalendar,
        archived,
        sortOrder
      ]);

  @override
  String toString() {
    return 'Habit(id: $id, ownerId: $ownerId, name: $name, startDate: $startDate, createdAt: $createdAt, updatedAt: $updatedAt, description: $description, icon: $icon, color: $color, section: $section, frequencyType: $frequencyType, weekDays: $weekDays, intervalDays: $intervalDays, weeklyTarget: $weeklyTarget, goalDays: $goalDays, goal: $goal, reminders: $reminders, constantReminder: $constantReminder, autoPopupLog: $autoPopupLog, showInCalendar: $showInCalendar, archived: $archived, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class $HabitCopyWith<$Res> {
  factory $HabitCopyWith(Habit value, $Res Function(Habit) _then) =
      _$HabitCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String ownerId,
      String name,
      DateTime startDate,
      DateTime createdAt,
      DateTime updatedAt,
      String description,
      String icon,
      String color,
      String section,
      HabitFrequencyType frequencyType,
      List<int> weekDays,
      int intervalDays,
      int weeklyTarget,
      int? goalDays,
      HabitGoal goal,
      List<String> reminders,
      bool constantReminder,
      bool autoPopupLog,
      bool showInCalendar,
      bool archived,
      int sortOrder});

  $HabitGoalCopyWith<$Res> get goal;
}

/// @nodoc
class _$HabitCopyWithImpl<$Res> implements $HabitCopyWith<$Res> {
  _$HabitCopyWithImpl(this._self, this._then);

  final Habit _self;
  final $Res Function(Habit) _then;

  /// Create a copy of Habit
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ownerId = null,
    Object? name = null,
    Object? startDate = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? description = null,
    Object? icon = null,
    Object? color = null,
    Object? section = null,
    Object? frequencyType = null,
    Object? weekDays = null,
    Object? intervalDays = null,
    Object? weeklyTarget = null,
    Object? goalDays = freezed,
    Object? goal = null,
    Object? reminders = null,
    Object? constantReminder = null,
    Object? autoPopupLog = null,
    Object? showInCalendar = null,
    Object? archived = null,
    Object? sortOrder = null,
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
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      icon: null == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
      color: null == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      section: null == section
          ? _self.section
          : section // ignore: cast_nullable_to_non_nullable
              as String,
      frequencyType: null == frequencyType
          ? _self.frequencyType
          : frequencyType // ignore: cast_nullable_to_non_nullable
              as HabitFrequencyType,
      weekDays: null == weekDays
          ? _self.weekDays
          : weekDays // ignore: cast_nullable_to_non_nullable
              as List<int>,
      intervalDays: null == intervalDays
          ? _self.intervalDays
          : intervalDays // ignore: cast_nullable_to_non_nullable
              as int,
      weeklyTarget: null == weeklyTarget
          ? _self.weeklyTarget
          : weeklyTarget // ignore: cast_nullable_to_non_nullable
              as int,
      goalDays: freezed == goalDays
          ? _self.goalDays
          : goalDays // ignore: cast_nullable_to_non_nullable
              as int?,
      goal: null == goal
          ? _self.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as HabitGoal,
      reminders: null == reminders
          ? _self.reminders
          : reminders // ignore: cast_nullable_to_non_nullable
              as List<String>,
      constantReminder: null == constantReminder
          ? _self.constantReminder
          : constantReminder // ignore: cast_nullable_to_non_nullable
              as bool,
      autoPopupLog: null == autoPopupLog
          ? _self.autoPopupLog
          : autoPopupLog // ignore: cast_nullable_to_non_nullable
              as bool,
      showInCalendar: null == showInCalendar
          ? _self.showInCalendar
          : showInCalendar // ignore: cast_nullable_to_non_nullable
              as bool,
      archived: null == archived
          ? _self.archived
          : archived // ignore: cast_nullable_to_non_nullable
              as bool,
      sortOrder: null == sortOrder
          ? _self.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }

  /// Create a copy of Habit
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $HabitGoalCopyWith<$Res> get goal {
    return $HabitGoalCopyWith<$Res>(_self.goal, (value) {
      return _then(_self.copyWith(goal: value));
    });
  }
}

/// Adds pattern-matching-related methods to [Habit].
extension HabitPatterns on Habit {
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
    TResult Function(_Habit value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Habit() when $default != null:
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
    TResult Function(_Habit value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Habit():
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
    TResult? Function(_Habit value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Habit() when $default != null:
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
            DateTime startDate,
            DateTime createdAt,
            DateTime updatedAt,
            String description,
            String icon,
            String color,
            String section,
            HabitFrequencyType frequencyType,
            List<int> weekDays,
            int intervalDays,
            int weeklyTarget,
            int? goalDays,
            HabitGoal goal,
            List<String> reminders,
            bool constantReminder,
            bool autoPopupLog,
            bool showInCalendar,
            bool archived,
            int sortOrder)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Habit() when $default != null:
        return $default(
            _that.id,
            _that.ownerId,
            _that.name,
            _that.startDate,
            _that.createdAt,
            _that.updatedAt,
            _that.description,
            _that.icon,
            _that.color,
            _that.section,
            _that.frequencyType,
            _that.weekDays,
            _that.intervalDays,
            _that.weeklyTarget,
            _that.goalDays,
            _that.goal,
            _that.reminders,
            _that.constantReminder,
            _that.autoPopupLog,
            _that.showInCalendar,
            _that.archived,
            _that.sortOrder);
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
            DateTime startDate,
            DateTime createdAt,
            DateTime updatedAt,
            String description,
            String icon,
            String color,
            String section,
            HabitFrequencyType frequencyType,
            List<int> weekDays,
            int intervalDays,
            int weeklyTarget,
            int? goalDays,
            HabitGoal goal,
            List<String> reminders,
            bool constantReminder,
            bool autoPopupLog,
            bool showInCalendar,
            bool archived,
            int sortOrder)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Habit():
        return $default(
            _that.id,
            _that.ownerId,
            _that.name,
            _that.startDate,
            _that.createdAt,
            _that.updatedAt,
            _that.description,
            _that.icon,
            _that.color,
            _that.section,
            _that.frequencyType,
            _that.weekDays,
            _that.intervalDays,
            _that.weeklyTarget,
            _that.goalDays,
            _that.goal,
            _that.reminders,
            _that.constantReminder,
            _that.autoPopupLog,
            _that.showInCalendar,
            _that.archived,
            _that.sortOrder);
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
            DateTime startDate,
            DateTime createdAt,
            DateTime updatedAt,
            String description,
            String icon,
            String color,
            String section,
            HabitFrequencyType frequencyType,
            List<int> weekDays,
            int intervalDays,
            int weeklyTarget,
            int? goalDays,
            HabitGoal goal,
            List<String> reminders,
            bool constantReminder,
            bool autoPopupLog,
            bool showInCalendar,
            bool archived,
            int sortOrder)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Habit() when $default != null:
        return $default(
            _that.id,
            _that.ownerId,
            _that.name,
            _that.startDate,
            _that.createdAt,
            _that.updatedAt,
            _that.description,
            _that.icon,
            _that.color,
            _that.section,
            _that.frequencyType,
            _that.weekDays,
            _that.intervalDays,
            _that.weeklyTarget,
            _that.goalDays,
            _that.goal,
            _that.reminders,
            _that.constantReminder,
            _that.autoPopupLog,
            _that.showInCalendar,
            _that.archived,
            _that.sortOrder);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Habit implements Habit {
  const _Habit(
      {@JsonKey(name: '_id') required this.id,
      required this.ownerId,
      required this.name,
      required this.startDate,
      required this.createdAt,
      required this.updatedAt,
      this.description = '',
      this.icon = 'check',
      this.color = '#3B82F6',
      this.section = 'Others',
      this.frequencyType = HabitFrequencyType.daily,
      final List<int> weekDays = const [1, 2, 3, 4, 5, 6, 7],
      this.intervalDays = 1,
      this.weeklyTarget = 1,
      this.goalDays,
      this.goal = const HabitGoal(),
      final List<String> reminders = const [],
      this.constantReminder = false,
      this.autoPopupLog = false,
      this.showInCalendar = true,
      this.archived = false,
      this.sortOrder = 0})
      : _weekDays = weekDays,
        _reminders = reminders;
  factory _Habit.fromJson(Map<String, dynamic> json) => _$HabitFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  final String ownerId;
  @override
  final String name;
  @override
  final DateTime startDate;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String icon;
  @override
  @JsonKey()
  final String color;
  @override
  @JsonKey()
  final String section;
  @override
  @JsonKey()
  final HabitFrequencyType frequencyType;
  final List<int> _weekDays;
  @override
  @JsonKey()
  List<int> get weekDays {
    if (_weekDays is EqualUnmodifiableListView) return _weekDays;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weekDays);
  }

  @override
  @JsonKey()
  final int intervalDays;
  @override
  @JsonKey()
  final int weeklyTarget;
  @override
  final int? goalDays;
  @override
  @JsonKey()
  final HabitGoal goal;
  final List<String> _reminders;
  @override
  @JsonKey()
  List<String> get reminders {
    if (_reminders is EqualUnmodifiableListView) return _reminders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reminders);
  }

  @override
  @JsonKey()
  final bool constantReminder;
  @override
  @JsonKey()
  final bool autoPopupLog;
  @override
  @JsonKey()
  final bool showInCalendar;
  @override
  @JsonKey()
  final bool archived;
  @override
  @JsonKey()
  final int sortOrder;

  /// Create a copy of Habit
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$HabitCopyWith<_Habit> get copyWith =>
      __$HabitCopyWithImpl<_Habit>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$HabitToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Habit &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.section, section) || other.section == section) &&
            (identical(other.frequencyType, frequencyType) ||
                other.frequencyType == frequencyType) &&
            const DeepCollectionEquality().equals(other._weekDays, _weekDays) &&
            (identical(other.intervalDays, intervalDays) ||
                other.intervalDays == intervalDays) &&
            (identical(other.weeklyTarget, weeklyTarget) ||
                other.weeklyTarget == weeklyTarget) &&
            (identical(other.goalDays, goalDays) ||
                other.goalDays == goalDays) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            const DeepCollectionEquality()
                .equals(other._reminders, _reminders) &&
            (identical(other.constantReminder, constantReminder) ||
                other.constantReminder == constantReminder) &&
            (identical(other.autoPopupLog, autoPopupLog) ||
                other.autoPopupLog == autoPopupLog) &&
            (identical(other.showInCalendar, showInCalendar) ||
                other.showInCalendar == showInCalendar) &&
            (identical(other.archived, archived) ||
                other.archived == archived) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        ownerId,
        name,
        startDate,
        createdAt,
        updatedAt,
        description,
        icon,
        color,
        section,
        frequencyType,
        const DeepCollectionEquality().hash(_weekDays),
        intervalDays,
        weeklyTarget,
        goalDays,
        goal,
        const DeepCollectionEquality().hash(_reminders),
        constantReminder,
        autoPopupLog,
        showInCalendar,
        archived,
        sortOrder
      ]);

  @override
  String toString() {
    return 'Habit(id: $id, ownerId: $ownerId, name: $name, startDate: $startDate, createdAt: $createdAt, updatedAt: $updatedAt, description: $description, icon: $icon, color: $color, section: $section, frequencyType: $frequencyType, weekDays: $weekDays, intervalDays: $intervalDays, weeklyTarget: $weeklyTarget, goalDays: $goalDays, goal: $goal, reminders: $reminders, constantReminder: $constantReminder, autoPopupLog: $autoPopupLog, showInCalendar: $showInCalendar, archived: $archived, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class _$HabitCopyWith<$Res> implements $HabitCopyWith<$Res> {
  factory _$HabitCopyWith(_Habit value, $Res Function(_Habit) _then) =
      __$HabitCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String ownerId,
      String name,
      DateTime startDate,
      DateTime createdAt,
      DateTime updatedAt,
      String description,
      String icon,
      String color,
      String section,
      HabitFrequencyType frequencyType,
      List<int> weekDays,
      int intervalDays,
      int weeklyTarget,
      int? goalDays,
      HabitGoal goal,
      List<String> reminders,
      bool constantReminder,
      bool autoPopupLog,
      bool showInCalendar,
      bool archived,
      int sortOrder});

  @override
  $HabitGoalCopyWith<$Res> get goal;
}

/// @nodoc
class __$HabitCopyWithImpl<$Res> implements _$HabitCopyWith<$Res> {
  __$HabitCopyWithImpl(this._self, this._then);

  final _Habit _self;
  final $Res Function(_Habit) _then;

  /// Create a copy of Habit
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? ownerId = null,
    Object? name = null,
    Object? startDate = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? description = null,
    Object? icon = null,
    Object? color = null,
    Object? section = null,
    Object? frequencyType = null,
    Object? weekDays = null,
    Object? intervalDays = null,
    Object? weeklyTarget = null,
    Object? goalDays = freezed,
    Object? goal = null,
    Object? reminders = null,
    Object? constantReminder = null,
    Object? autoPopupLog = null,
    Object? showInCalendar = null,
    Object? archived = null,
    Object? sortOrder = null,
  }) {
    return _then(_Habit(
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
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      icon: null == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
      color: null == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      section: null == section
          ? _self.section
          : section // ignore: cast_nullable_to_non_nullable
              as String,
      frequencyType: null == frequencyType
          ? _self.frequencyType
          : frequencyType // ignore: cast_nullable_to_non_nullable
              as HabitFrequencyType,
      weekDays: null == weekDays
          ? _self._weekDays
          : weekDays // ignore: cast_nullable_to_non_nullable
              as List<int>,
      intervalDays: null == intervalDays
          ? _self.intervalDays
          : intervalDays // ignore: cast_nullable_to_non_nullable
              as int,
      weeklyTarget: null == weeklyTarget
          ? _self.weeklyTarget
          : weeklyTarget // ignore: cast_nullable_to_non_nullable
              as int,
      goalDays: freezed == goalDays
          ? _self.goalDays
          : goalDays // ignore: cast_nullable_to_non_nullable
              as int?,
      goal: null == goal
          ? _self.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as HabitGoal,
      reminders: null == reminders
          ? _self._reminders
          : reminders // ignore: cast_nullable_to_non_nullable
              as List<String>,
      constantReminder: null == constantReminder
          ? _self.constantReminder
          : constantReminder // ignore: cast_nullable_to_non_nullable
              as bool,
      autoPopupLog: null == autoPopupLog
          ? _self.autoPopupLog
          : autoPopupLog // ignore: cast_nullable_to_non_nullable
              as bool,
      showInCalendar: null == showInCalendar
          ? _self.showInCalendar
          : showInCalendar // ignore: cast_nullable_to_non_nullable
              as bool,
      archived: null == archived
          ? _self.archived
          : archived // ignore: cast_nullable_to_non_nullable
              as bool,
      sortOrder: null == sortOrder
          ? _self.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }

  /// Create a copy of Habit
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $HabitGoalCopyWith<$Res> get goal {
    return $HabitGoalCopyWith<$Res>(_self.goal, (value) {
      return _then(_self.copyWith(goal: value));
    });
  }
}

// dart format on
