// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calendar_list.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CalendarList {
  @JsonKey(name: '_id')
  String get id;
  String get ownerId;
  String get name;
  DateTime get createdAt;
  DateTime get updatedAt;
  String get color;
  String get icon;
  ListViewType get viewType;
  bool get isInbox;
  bool get showInCalendar;
  int get sortOrder;

  /// Create a copy of CalendarList
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CalendarListCopyWith<CalendarList> get copyWith =>
      _$CalendarListCopyWithImpl<CalendarList>(
          this as CalendarList, _$identity);

  /// Serializes this CalendarList to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CalendarList &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.viewType, viewType) ||
                other.viewType == viewType) &&
            (identical(other.isInbox, isInbox) || other.isInbox == isInbox) &&
            (identical(other.showInCalendar, showInCalendar) ||
                other.showInCalendar == showInCalendar) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, ownerId, name, createdAt,
      updatedAt, color, icon, viewType, isInbox, showInCalendar, sortOrder);

  @override
  String toString() {
    return 'CalendarList(id: $id, ownerId: $ownerId, name: $name, createdAt: $createdAt, updatedAt: $updatedAt, color: $color, icon: $icon, viewType: $viewType, isInbox: $isInbox, showInCalendar: $showInCalendar, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class $CalendarListCopyWith<$Res> {
  factory $CalendarListCopyWith(
          CalendarList value, $Res Function(CalendarList) _then) =
      _$CalendarListCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String ownerId,
      String name,
      DateTime createdAt,
      DateTime updatedAt,
      String color,
      String icon,
      ListViewType viewType,
      bool isInbox,
      bool showInCalendar,
      int sortOrder});
}

/// @nodoc
class _$CalendarListCopyWithImpl<$Res> implements $CalendarListCopyWith<$Res> {
  _$CalendarListCopyWithImpl(this._self, this._then);

  final CalendarList _self;
  final $Res Function(CalendarList) _then;

  /// Create a copy of CalendarList
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ownerId = null,
    Object? name = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? color = null,
    Object? icon = null,
    Object? viewType = null,
    Object? isInbox = null,
    Object? showInCalendar = null,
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
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      color: null == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      icon: null == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
      viewType: null == viewType
          ? _self.viewType
          : viewType // ignore: cast_nullable_to_non_nullable
              as ListViewType,
      isInbox: null == isInbox
          ? _self.isInbox
          : isInbox // ignore: cast_nullable_to_non_nullable
              as bool,
      showInCalendar: null == showInCalendar
          ? _self.showInCalendar
          : showInCalendar // ignore: cast_nullable_to_non_nullable
              as bool,
      sortOrder: null == sortOrder
          ? _self.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [CalendarList].
extension CalendarListPatterns on CalendarList {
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
    TResult Function(_CalendarList value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalendarList() when $default != null:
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
    TResult Function(_CalendarList value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarList():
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
    TResult? Function(_CalendarList value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarList() when $default != null:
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
            DateTime createdAt,
            DateTime updatedAt,
            String color,
            String icon,
            ListViewType viewType,
            bool isInbox,
            bool showInCalendar,
            int sortOrder)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalendarList() when $default != null:
        return $default(
            _that.id,
            _that.ownerId,
            _that.name,
            _that.createdAt,
            _that.updatedAt,
            _that.color,
            _that.icon,
            _that.viewType,
            _that.isInbox,
            _that.showInCalendar,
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
            DateTime createdAt,
            DateTime updatedAt,
            String color,
            String icon,
            ListViewType viewType,
            bool isInbox,
            bool showInCalendar,
            int sortOrder)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarList():
        return $default(
            _that.id,
            _that.ownerId,
            _that.name,
            _that.createdAt,
            _that.updatedAt,
            _that.color,
            _that.icon,
            _that.viewType,
            _that.isInbox,
            _that.showInCalendar,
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
            DateTime createdAt,
            DateTime updatedAt,
            String color,
            String icon,
            ListViewType viewType,
            bool isInbox,
            bool showInCalendar,
            int sortOrder)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarList() when $default != null:
        return $default(
            _that.id,
            _that.ownerId,
            _that.name,
            _that.createdAt,
            _that.updatedAt,
            _that.color,
            _that.icon,
            _that.viewType,
            _that.isInbox,
            _that.showInCalendar,
            _that.sortOrder);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CalendarList implements CalendarList {
  const _CalendarList(
      {@JsonKey(name: '_id') required this.id,
      required this.ownerId,
      required this.name,
      required this.createdAt,
      required this.updatedAt,
      this.color = '#3B82F6',
      this.icon = 'list',
      this.viewType = ListViewType.list,
      this.isInbox = false,
      this.showInCalendar = true,
      this.sortOrder = 0});
  factory _CalendarList.fromJson(Map<String, dynamic> json) =>
      _$CalendarListFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  final String ownerId;
  @override
  final String name;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  @JsonKey()
  final String color;
  @override
  @JsonKey()
  final String icon;
  @override
  @JsonKey()
  final ListViewType viewType;
  @override
  @JsonKey()
  final bool isInbox;
  @override
  @JsonKey()
  final bool showInCalendar;
  @override
  @JsonKey()
  final int sortOrder;

  /// Create a copy of CalendarList
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CalendarListCopyWith<_CalendarList> get copyWith =>
      __$CalendarListCopyWithImpl<_CalendarList>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CalendarListToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CalendarList &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.viewType, viewType) ||
                other.viewType == viewType) &&
            (identical(other.isInbox, isInbox) || other.isInbox == isInbox) &&
            (identical(other.showInCalendar, showInCalendar) ||
                other.showInCalendar == showInCalendar) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, ownerId, name, createdAt,
      updatedAt, color, icon, viewType, isInbox, showInCalendar, sortOrder);

  @override
  String toString() {
    return 'CalendarList(id: $id, ownerId: $ownerId, name: $name, createdAt: $createdAt, updatedAt: $updatedAt, color: $color, icon: $icon, viewType: $viewType, isInbox: $isInbox, showInCalendar: $showInCalendar, sortOrder: $sortOrder)';
  }
}

/// @nodoc
abstract mixin class _$CalendarListCopyWith<$Res>
    implements $CalendarListCopyWith<$Res> {
  factory _$CalendarListCopyWith(
          _CalendarList value, $Res Function(_CalendarList) _then) =
      __$CalendarListCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String id,
      String ownerId,
      String name,
      DateTime createdAt,
      DateTime updatedAt,
      String color,
      String icon,
      ListViewType viewType,
      bool isInbox,
      bool showInCalendar,
      int sortOrder});
}

/// @nodoc
class __$CalendarListCopyWithImpl<$Res>
    implements _$CalendarListCopyWith<$Res> {
  __$CalendarListCopyWithImpl(this._self, this._then);

  final _CalendarList _self;
  final $Res Function(_CalendarList) _then;

  /// Create a copy of CalendarList
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? ownerId = null,
    Object? name = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? color = null,
    Object? icon = null,
    Object? viewType = null,
    Object? isInbox = null,
    Object? showInCalendar = null,
    Object? sortOrder = null,
  }) {
    return _then(_CalendarList(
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
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      color: null == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      icon: null == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
      viewType: null == viewType
          ? _self.viewType
          : viewType // ignore: cast_nullable_to_non_nullable
              as ListViewType,
      isInbox: null == isInbox
          ? _self.isInbox
          : isInbox // ignore: cast_nullable_to_non_nullable
              as bool,
      showInCalendar: null == showInCalendar
          ? _self.showInCalendar
          : showInCalendar // ignore: cast_nullable_to_non_nullable
              as bool,
      sortOrder: null == sortOrder
          ? _self.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
