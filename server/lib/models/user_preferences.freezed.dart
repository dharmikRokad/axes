// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_preferences.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserPreferences {
  String get themeMode;
  String get colorSeries;
  String get appIcon;
  String get fontSize;
  bool get showSidebarCount;
  bool get hideNote;
  bool get showListColor;
  String get completedTaskStyle;
  String get timeFormat;
  String get startWeekOn;
  String get additionalCalendar;
  bool get showWeekNumbers;
  bool get timeZoneEnabled;
  List<String> get tabBarOrder;
  Map<String, dynamic> get extra;

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserPreferencesCopyWith<UserPreferences> get copyWith =>
      _$UserPreferencesCopyWithImpl<UserPreferences>(
          this as UserPreferences, _$identity);

  /// Serializes this UserPreferences to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserPreferences &&
            (identical(other.themeMode, themeMode) ||
                other.themeMode == themeMode) &&
            (identical(other.colorSeries, colorSeries) ||
                other.colorSeries == colorSeries) &&
            (identical(other.appIcon, appIcon) || other.appIcon == appIcon) &&
            (identical(other.fontSize, fontSize) ||
                other.fontSize == fontSize) &&
            (identical(other.showSidebarCount, showSidebarCount) ||
                other.showSidebarCount == showSidebarCount) &&
            (identical(other.hideNote, hideNote) ||
                other.hideNote == hideNote) &&
            (identical(other.showListColor, showListColor) ||
                other.showListColor == showListColor) &&
            (identical(other.completedTaskStyle, completedTaskStyle) ||
                other.completedTaskStyle == completedTaskStyle) &&
            (identical(other.timeFormat, timeFormat) ||
                other.timeFormat == timeFormat) &&
            (identical(other.startWeekOn, startWeekOn) ||
                other.startWeekOn == startWeekOn) &&
            (identical(other.additionalCalendar, additionalCalendar) ||
                other.additionalCalendar == additionalCalendar) &&
            (identical(other.showWeekNumbers, showWeekNumbers) ||
                other.showWeekNumbers == showWeekNumbers) &&
            (identical(other.timeZoneEnabled, timeZoneEnabled) ||
                other.timeZoneEnabled == timeZoneEnabled) &&
            const DeepCollectionEquality()
                .equals(other.tabBarOrder, tabBarOrder) &&
            const DeepCollectionEquality().equals(other.extra, extra));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      themeMode,
      colorSeries,
      appIcon,
      fontSize,
      showSidebarCount,
      hideNote,
      showListColor,
      completedTaskStyle,
      timeFormat,
      startWeekOn,
      additionalCalendar,
      showWeekNumbers,
      timeZoneEnabled,
      const DeepCollectionEquality().hash(tabBarOrder),
      const DeepCollectionEquality().hash(extra));

  @override
  String toString() {
    return 'UserPreferences(themeMode: $themeMode, colorSeries: $colorSeries, appIcon: $appIcon, fontSize: $fontSize, showSidebarCount: $showSidebarCount, hideNote: $hideNote, showListColor: $showListColor, completedTaskStyle: $completedTaskStyle, timeFormat: $timeFormat, startWeekOn: $startWeekOn, additionalCalendar: $additionalCalendar, showWeekNumbers: $showWeekNumbers, timeZoneEnabled: $timeZoneEnabled, tabBarOrder: $tabBarOrder, extra: $extra)';
  }
}

/// @nodoc
abstract mixin class $UserPreferencesCopyWith<$Res> {
  factory $UserPreferencesCopyWith(
          UserPreferences value, $Res Function(UserPreferences) _then) =
      _$UserPreferencesCopyWithImpl;
  @useResult
  $Res call(
      {String themeMode,
      String colorSeries,
      String appIcon,
      String fontSize,
      bool showSidebarCount,
      bool hideNote,
      bool showListColor,
      String completedTaskStyle,
      String timeFormat,
      String startWeekOn,
      String additionalCalendar,
      bool showWeekNumbers,
      bool timeZoneEnabled,
      List<String> tabBarOrder,
      Map<String, dynamic> extra});
}

/// @nodoc
class _$UserPreferencesCopyWithImpl<$Res>
    implements $UserPreferencesCopyWith<$Res> {
  _$UserPreferencesCopyWithImpl(this._self, this._then);

  final UserPreferences _self;
  final $Res Function(UserPreferences) _then;

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? themeMode = null,
    Object? colorSeries = null,
    Object? appIcon = null,
    Object? fontSize = null,
    Object? showSidebarCount = null,
    Object? hideNote = null,
    Object? showListColor = null,
    Object? completedTaskStyle = null,
    Object? timeFormat = null,
    Object? startWeekOn = null,
    Object? additionalCalendar = null,
    Object? showWeekNumbers = null,
    Object? timeZoneEnabled = null,
    Object? tabBarOrder = null,
    Object? extra = null,
  }) {
    return _then(_self.copyWith(
      themeMode: null == themeMode
          ? _self.themeMode
          : themeMode // ignore: cast_nullable_to_non_nullable
              as String,
      colorSeries: null == colorSeries
          ? _self.colorSeries
          : colorSeries // ignore: cast_nullable_to_non_nullable
              as String,
      appIcon: null == appIcon
          ? _self.appIcon
          : appIcon // ignore: cast_nullable_to_non_nullable
              as String,
      fontSize: null == fontSize
          ? _self.fontSize
          : fontSize // ignore: cast_nullable_to_non_nullable
              as String,
      showSidebarCount: null == showSidebarCount
          ? _self.showSidebarCount
          : showSidebarCount // ignore: cast_nullable_to_non_nullable
              as bool,
      hideNote: null == hideNote
          ? _self.hideNote
          : hideNote // ignore: cast_nullable_to_non_nullable
              as bool,
      showListColor: null == showListColor
          ? _self.showListColor
          : showListColor // ignore: cast_nullable_to_non_nullable
              as bool,
      completedTaskStyle: null == completedTaskStyle
          ? _self.completedTaskStyle
          : completedTaskStyle // ignore: cast_nullable_to_non_nullable
              as String,
      timeFormat: null == timeFormat
          ? _self.timeFormat
          : timeFormat // ignore: cast_nullable_to_non_nullable
              as String,
      startWeekOn: null == startWeekOn
          ? _self.startWeekOn
          : startWeekOn // ignore: cast_nullable_to_non_nullable
              as String,
      additionalCalendar: null == additionalCalendar
          ? _self.additionalCalendar
          : additionalCalendar // ignore: cast_nullable_to_non_nullable
              as String,
      showWeekNumbers: null == showWeekNumbers
          ? _self.showWeekNumbers
          : showWeekNumbers // ignore: cast_nullable_to_non_nullable
              as bool,
      timeZoneEnabled: null == timeZoneEnabled
          ? _self.timeZoneEnabled
          : timeZoneEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      tabBarOrder: null == tabBarOrder
          ? _self.tabBarOrder
          : tabBarOrder // ignore: cast_nullable_to_non_nullable
              as List<String>,
      extra: null == extra
          ? _self.extra
          : extra // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// Adds pattern-matching-related methods to [UserPreferences].
extension UserPreferencesPatterns on UserPreferences {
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
    TResult Function(_UserPreferences value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserPreferences() when $default != null:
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
    TResult Function(_UserPreferences value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserPreferences():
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
    TResult? Function(_UserPreferences value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserPreferences() when $default != null:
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
            String themeMode,
            String colorSeries,
            String appIcon,
            String fontSize,
            bool showSidebarCount,
            bool hideNote,
            bool showListColor,
            String completedTaskStyle,
            String timeFormat,
            String startWeekOn,
            String additionalCalendar,
            bool showWeekNumbers,
            bool timeZoneEnabled,
            List<String> tabBarOrder,
            Map<String, dynamic> extra)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserPreferences() when $default != null:
        return $default(
            _that.themeMode,
            _that.colorSeries,
            _that.appIcon,
            _that.fontSize,
            _that.showSidebarCount,
            _that.hideNote,
            _that.showListColor,
            _that.completedTaskStyle,
            _that.timeFormat,
            _that.startWeekOn,
            _that.additionalCalendar,
            _that.showWeekNumbers,
            _that.timeZoneEnabled,
            _that.tabBarOrder,
            _that.extra);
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
            String themeMode,
            String colorSeries,
            String appIcon,
            String fontSize,
            bool showSidebarCount,
            bool hideNote,
            bool showListColor,
            String completedTaskStyle,
            String timeFormat,
            String startWeekOn,
            String additionalCalendar,
            bool showWeekNumbers,
            bool timeZoneEnabled,
            List<String> tabBarOrder,
            Map<String, dynamic> extra)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserPreferences():
        return $default(
            _that.themeMode,
            _that.colorSeries,
            _that.appIcon,
            _that.fontSize,
            _that.showSidebarCount,
            _that.hideNote,
            _that.showListColor,
            _that.completedTaskStyle,
            _that.timeFormat,
            _that.startWeekOn,
            _that.additionalCalendar,
            _that.showWeekNumbers,
            _that.timeZoneEnabled,
            _that.tabBarOrder,
            _that.extra);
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
            String themeMode,
            String colorSeries,
            String appIcon,
            String fontSize,
            bool showSidebarCount,
            bool hideNote,
            bool showListColor,
            String completedTaskStyle,
            String timeFormat,
            String startWeekOn,
            String additionalCalendar,
            bool showWeekNumbers,
            bool timeZoneEnabled,
            List<String> tabBarOrder,
            Map<String, dynamic> extra)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserPreferences() when $default != null:
        return $default(
            _that.themeMode,
            _that.colorSeries,
            _that.appIcon,
            _that.fontSize,
            _that.showSidebarCount,
            _that.hideNote,
            _that.showListColor,
            _that.completedTaskStyle,
            _that.timeFormat,
            _that.startWeekOn,
            _that.additionalCalendar,
            _that.showWeekNumbers,
            _that.timeZoneEnabled,
            _that.tabBarOrder,
            _that.extra);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UserPreferences implements UserPreferences {
  const _UserPreferences(
      {this.themeMode = 'system',
      this.colorSeries = 'default',
      this.appIcon = 'default',
      this.fontSize = 'default',
      this.showSidebarCount = true,
      this.hideNote = false,
      this.showListColor = true,
      this.completedTaskStyle = 'default',
      this.timeFormat = 'system',
      this.startWeekOn = 'monday',
      this.additionalCalendar = 'none',
      this.showWeekNumbers = false,
      this.timeZoneEnabled = false,
      final List<String> tabBarOrder = const [
        'today',
        'calendar',
        'habits',
        'countdown',
        'settings'
      ],
      final Map<String, dynamic> extra = const {}})
      : _tabBarOrder = tabBarOrder,
        _extra = extra;
  factory _UserPreferences.fromJson(Map<String, dynamic> json) =>
      _$UserPreferencesFromJson(json);

  @override
  @JsonKey()
  final String themeMode;
  @override
  @JsonKey()
  final String colorSeries;
  @override
  @JsonKey()
  final String appIcon;
  @override
  @JsonKey()
  final String fontSize;
  @override
  @JsonKey()
  final bool showSidebarCount;
  @override
  @JsonKey()
  final bool hideNote;
  @override
  @JsonKey()
  final bool showListColor;
  @override
  @JsonKey()
  final String completedTaskStyle;
  @override
  @JsonKey()
  final String timeFormat;
  @override
  @JsonKey()
  final String startWeekOn;
  @override
  @JsonKey()
  final String additionalCalendar;
  @override
  @JsonKey()
  final bool showWeekNumbers;
  @override
  @JsonKey()
  final bool timeZoneEnabled;
  final List<String> _tabBarOrder;
  @override
  @JsonKey()
  List<String> get tabBarOrder {
    if (_tabBarOrder is EqualUnmodifiableListView) return _tabBarOrder;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tabBarOrder);
  }

  final Map<String, dynamic> _extra;
  @override
  @JsonKey()
  Map<String, dynamic> get extra {
    if (_extra is EqualUnmodifiableMapView) return _extra;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_extra);
  }

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserPreferencesCopyWith<_UserPreferences> get copyWith =>
      __$UserPreferencesCopyWithImpl<_UserPreferences>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserPreferencesToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserPreferences &&
            (identical(other.themeMode, themeMode) ||
                other.themeMode == themeMode) &&
            (identical(other.colorSeries, colorSeries) ||
                other.colorSeries == colorSeries) &&
            (identical(other.appIcon, appIcon) || other.appIcon == appIcon) &&
            (identical(other.fontSize, fontSize) ||
                other.fontSize == fontSize) &&
            (identical(other.showSidebarCount, showSidebarCount) ||
                other.showSidebarCount == showSidebarCount) &&
            (identical(other.hideNote, hideNote) ||
                other.hideNote == hideNote) &&
            (identical(other.showListColor, showListColor) ||
                other.showListColor == showListColor) &&
            (identical(other.completedTaskStyle, completedTaskStyle) ||
                other.completedTaskStyle == completedTaskStyle) &&
            (identical(other.timeFormat, timeFormat) ||
                other.timeFormat == timeFormat) &&
            (identical(other.startWeekOn, startWeekOn) ||
                other.startWeekOn == startWeekOn) &&
            (identical(other.additionalCalendar, additionalCalendar) ||
                other.additionalCalendar == additionalCalendar) &&
            (identical(other.showWeekNumbers, showWeekNumbers) ||
                other.showWeekNumbers == showWeekNumbers) &&
            (identical(other.timeZoneEnabled, timeZoneEnabled) ||
                other.timeZoneEnabled == timeZoneEnabled) &&
            const DeepCollectionEquality()
                .equals(other._tabBarOrder, _tabBarOrder) &&
            const DeepCollectionEquality().equals(other._extra, _extra));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      themeMode,
      colorSeries,
      appIcon,
      fontSize,
      showSidebarCount,
      hideNote,
      showListColor,
      completedTaskStyle,
      timeFormat,
      startWeekOn,
      additionalCalendar,
      showWeekNumbers,
      timeZoneEnabled,
      const DeepCollectionEquality().hash(_tabBarOrder),
      const DeepCollectionEquality().hash(_extra));

  @override
  String toString() {
    return 'UserPreferences(themeMode: $themeMode, colorSeries: $colorSeries, appIcon: $appIcon, fontSize: $fontSize, showSidebarCount: $showSidebarCount, hideNote: $hideNote, showListColor: $showListColor, completedTaskStyle: $completedTaskStyle, timeFormat: $timeFormat, startWeekOn: $startWeekOn, additionalCalendar: $additionalCalendar, showWeekNumbers: $showWeekNumbers, timeZoneEnabled: $timeZoneEnabled, tabBarOrder: $tabBarOrder, extra: $extra)';
  }
}

/// @nodoc
abstract mixin class _$UserPreferencesCopyWith<$Res>
    implements $UserPreferencesCopyWith<$Res> {
  factory _$UserPreferencesCopyWith(
          _UserPreferences value, $Res Function(_UserPreferences) _then) =
      __$UserPreferencesCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String themeMode,
      String colorSeries,
      String appIcon,
      String fontSize,
      bool showSidebarCount,
      bool hideNote,
      bool showListColor,
      String completedTaskStyle,
      String timeFormat,
      String startWeekOn,
      String additionalCalendar,
      bool showWeekNumbers,
      bool timeZoneEnabled,
      List<String> tabBarOrder,
      Map<String, dynamic> extra});
}

/// @nodoc
class __$UserPreferencesCopyWithImpl<$Res>
    implements _$UserPreferencesCopyWith<$Res> {
  __$UserPreferencesCopyWithImpl(this._self, this._then);

  final _UserPreferences _self;
  final $Res Function(_UserPreferences) _then;

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? themeMode = null,
    Object? colorSeries = null,
    Object? appIcon = null,
    Object? fontSize = null,
    Object? showSidebarCount = null,
    Object? hideNote = null,
    Object? showListColor = null,
    Object? completedTaskStyle = null,
    Object? timeFormat = null,
    Object? startWeekOn = null,
    Object? additionalCalendar = null,
    Object? showWeekNumbers = null,
    Object? timeZoneEnabled = null,
    Object? tabBarOrder = null,
    Object? extra = null,
  }) {
    return _then(_UserPreferences(
      themeMode: null == themeMode
          ? _self.themeMode
          : themeMode // ignore: cast_nullable_to_non_nullable
              as String,
      colorSeries: null == colorSeries
          ? _self.colorSeries
          : colorSeries // ignore: cast_nullable_to_non_nullable
              as String,
      appIcon: null == appIcon
          ? _self.appIcon
          : appIcon // ignore: cast_nullable_to_non_nullable
              as String,
      fontSize: null == fontSize
          ? _self.fontSize
          : fontSize // ignore: cast_nullable_to_non_nullable
              as String,
      showSidebarCount: null == showSidebarCount
          ? _self.showSidebarCount
          : showSidebarCount // ignore: cast_nullable_to_non_nullable
              as bool,
      hideNote: null == hideNote
          ? _self.hideNote
          : hideNote // ignore: cast_nullable_to_non_nullable
              as bool,
      showListColor: null == showListColor
          ? _self.showListColor
          : showListColor // ignore: cast_nullable_to_non_nullable
              as bool,
      completedTaskStyle: null == completedTaskStyle
          ? _self.completedTaskStyle
          : completedTaskStyle // ignore: cast_nullable_to_non_nullable
              as String,
      timeFormat: null == timeFormat
          ? _self.timeFormat
          : timeFormat // ignore: cast_nullable_to_non_nullable
              as String,
      startWeekOn: null == startWeekOn
          ? _self.startWeekOn
          : startWeekOn // ignore: cast_nullable_to_non_nullable
              as String,
      additionalCalendar: null == additionalCalendar
          ? _self.additionalCalendar
          : additionalCalendar // ignore: cast_nullable_to_non_nullable
              as String,
      showWeekNumbers: null == showWeekNumbers
          ? _self.showWeekNumbers
          : showWeekNumbers // ignore: cast_nullable_to_non_nullable
              as bool,
      timeZoneEnabled: null == timeZoneEnabled
          ? _self.timeZoneEnabled
          : timeZoneEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      tabBarOrder: null == tabBarOrder
          ? _self._tabBarOrder
          : tabBarOrder // ignore: cast_nullable_to_non_nullable
              as List<String>,
      extra: null == extra
          ? _self._extra
          : extra // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

// dart format on
