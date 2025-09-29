// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'clock_record_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ClockRecordModel _$ClockRecordModelFromJson(Map<String, dynamic> json) {
  return _ClockRecordModel.fromJson(json);
}

/// @nodoc
mixin _$ClockRecordModel {
  String get id => throw _privateConstructorUsedError;
  String get staffId => throw _privateConstructorUsedError;
  String get businessId => throw _privateConstructorUsedError;
  DateTime get date =>
      throw _privateConstructorUsedError; // Date of the work day (YYYY-MM-DD)
  List<ClockEntryModel> get entries => throw _privateConstructorUsedError;
  ClockStatusModel? get currentStatus => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ClockRecordModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ClockRecordModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClockRecordModelCopyWith<ClockRecordModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClockRecordModelCopyWith<$Res> {
  factory $ClockRecordModelCopyWith(
          ClockRecordModel value, $Res Function(ClockRecordModel) then) =
      _$ClockRecordModelCopyWithImpl<$Res, ClockRecordModel>;
  @useResult
  $Res call(
      {String id,
      String staffId,
      String businessId,
      DateTime date,
      List<ClockEntryModel> entries,
      ClockStatusModel? currentStatus,
      @TimestampConverter() DateTime? createdAt,
      @TimestampConverter() DateTime? updatedAt});

  $ClockStatusModelCopyWith<$Res>? get currentStatus;
}

/// @nodoc
class _$ClockRecordModelCopyWithImpl<$Res, $Val extends ClockRecordModel>
    implements $ClockRecordModelCopyWith<$Res> {
  _$ClockRecordModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ClockRecordModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? staffId = null,
    Object? businessId = null,
    Object? date = null,
    Object? entries = null,
    Object? currentStatus = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      staffId: null == staffId
          ? _value.staffId
          : staffId // ignore: cast_nullable_to_non_nullable
              as String,
      businessId: null == businessId
          ? _value.businessId
          : businessId // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      entries: null == entries
          ? _value.entries
          : entries // ignore: cast_nullable_to_non_nullable
              as List<ClockEntryModel>,
      currentStatus: freezed == currentStatus
          ? _value.currentStatus
          : currentStatus // ignore: cast_nullable_to_non_nullable
              as ClockStatusModel?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  /// Create a copy of ClockRecordModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ClockStatusModelCopyWith<$Res>? get currentStatus {
    if (_value.currentStatus == null) {
      return null;
    }

    return $ClockStatusModelCopyWith<$Res>(_value.currentStatus!, (value) {
      return _then(_value.copyWith(currentStatus: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ClockRecordModelImplCopyWith<$Res>
    implements $ClockRecordModelCopyWith<$Res> {
  factory _$$ClockRecordModelImplCopyWith(_$ClockRecordModelImpl value,
          $Res Function(_$ClockRecordModelImpl) then) =
      __$$ClockRecordModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String staffId,
      String businessId,
      DateTime date,
      List<ClockEntryModel> entries,
      ClockStatusModel? currentStatus,
      @TimestampConverter() DateTime? createdAt,
      @TimestampConverter() DateTime? updatedAt});

  @override
  $ClockStatusModelCopyWith<$Res>? get currentStatus;
}

/// @nodoc
class __$$ClockRecordModelImplCopyWithImpl<$Res>
    extends _$ClockRecordModelCopyWithImpl<$Res, _$ClockRecordModelImpl>
    implements _$$ClockRecordModelImplCopyWith<$Res> {
  __$$ClockRecordModelImplCopyWithImpl(_$ClockRecordModelImpl _value,
      $Res Function(_$ClockRecordModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ClockRecordModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? staffId = null,
    Object? businessId = null,
    Object? date = null,
    Object? entries = null,
    Object? currentStatus = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$ClockRecordModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      staffId: null == staffId
          ? _value.staffId
          : staffId // ignore: cast_nullable_to_non_nullable
              as String,
      businessId: null == businessId
          ? _value.businessId
          : businessId // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      entries: null == entries
          ? _value._entries
          : entries // ignore: cast_nullable_to_non_nullable
              as List<ClockEntryModel>,
      currentStatus: freezed == currentStatus
          ? _value.currentStatus
          : currentStatus // ignore: cast_nullable_to_non_nullable
              as ClockStatusModel?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ClockRecordModelImpl implements _ClockRecordModel {
  const _$ClockRecordModelImpl(
      {required this.id,
      required this.staffId,
      required this.businessId,
      required this.date,
      required final List<ClockEntryModel> entries,
      this.currentStatus,
      @TimestampConverter() this.createdAt,
      @TimestampConverter() this.updatedAt})
      : _entries = entries;

  factory _$ClockRecordModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClockRecordModelImplFromJson(json);

  @override
  final String id;
  @override
  final String staffId;
  @override
  final String businessId;
  @override
  final DateTime date;
// Date of the work day (YYYY-MM-DD)
  final List<ClockEntryModel> _entries;
// Date of the work day (YYYY-MM-DD)
  @override
  List<ClockEntryModel> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  final ClockStatusModel? currentStatus;
  @override
  @TimestampConverter()
  final DateTime? createdAt;
  @override
  @TimestampConverter()
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ClockRecordModel(id: $id, staffId: $staffId, businessId: $businessId, date: $date, entries: $entries, currentStatus: $currentStatus, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClockRecordModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.staffId, staffId) || other.staffId == staffId) &&
            (identical(other.businessId, businessId) ||
                other.businessId == businessId) &&
            (identical(other.date, date) || other.date == date) &&
            const DeepCollectionEquality().equals(other._entries, _entries) &&
            (identical(other.currentStatus, currentStatus) ||
                other.currentStatus == currentStatus) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      staffId,
      businessId,
      date,
      const DeepCollectionEquality().hash(_entries),
      currentStatus,
      createdAt,
      updatedAt);

  /// Create a copy of ClockRecordModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClockRecordModelImplCopyWith<_$ClockRecordModelImpl> get copyWith =>
      __$$ClockRecordModelImplCopyWithImpl<_$ClockRecordModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ClockRecordModelImplToJson(
      this,
    );
  }
}

abstract class _ClockRecordModel implements ClockRecordModel {
  const factory _ClockRecordModel(
          {required final String id,
          required final String staffId,
          required final String businessId,
          required final DateTime date,
          required final List<ClockEntryModel> entries,
          final ClockStatusModel? currentStatus,
          @TimestampConverter() final DateTime? createdAt,
          @TimestampConverter() final DateTime? updatedAt}) =
      _$ClockRecordModelImpl;

  factory _ClockRecordModel.fromJson(Map<String, dynamic> json) =
      _$ClockRecordModelImpl.fromJson;

  @override
  String get id;
  @override
  String get staffId;
  @override
  String get businessId;
  @override
  DateTime get date; // Date of the work day (YYYY-MM-DD)
  @override
  List<ClockEntryModel> get entries;
  @override
  ClockStatusModel? get currentStatus;
  @override
  @TimestampConverter()
  DateTime? get createdAt;
  @override
  @TimestampConverter()
  DateTime? get updatedAt;

  /// Create a copy of ClockRecordModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClockRecordModelImplCopyWith<_$ClockRecordModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ClockEntryModel _$ClockEntryModelFromJson(Map<String, dynamic> json) {
  return _ClockEntryModel.fromJson(json);
}

/// @nodoc
mixin _$ClockEntryModel {
  String get id => throw _privateConstructorUsedError;
  ClockActionType get action => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime get timestamp => throw _privateConstructorUsedError;
  LocationModel get location => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this ClockEntryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ClockEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClockEntryModelCopyWith<ClockEntryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClockEntryModelCopyWith<$Res> {
  factory $ClockEntryModelCopyWith(
          ClockEntryModel value, $Res Function(ClockEntryModel) then) =
      _$ClockEntryModelCopyWithImpl<$Res, ClockEntryModel>;
  @useResult
  $Res call(
      {String id,
      ClockActionType action,
      @TimestampConverter() DateTime timestamp,
      LocationModel location,
      String? notes});

  $LocationModelCopyWith<$Res> get location;
}

/// @nodoc
class _$ClockEntryModelCopyWithImpl<$Res, $Val extends ClockEntryModel>
    implements $ClockEntryModelCopyWith<$Res> {
  _$ClockEntryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ClockEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? action = null,
    Object? timestamp = null,
    Object? location = null,
    Object? notes = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      action: null == action
          ? _value.action
          : action // ignore: cast_nullable_to_non_nullable
              as ClockActionType,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of ClockEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res> get location {
    return $LocationModelCopyWith<$Res>(_value.location, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ClockEntryModelImplCopyWith<$Res>
    implements $ClockEntryModelCopyWith<$Res> {
  factory _$$ClockEntryModelImplCopyWith(_$ClockEntryModelImpl value,
          $Res Function(_$ClockEntryModelImpl) then) =
      __$$ClockEntryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      ClockActionType action,
      @TimestampConverter() DateTime timestamp,
      LocationModel location,
      String? notes});

  @override
  $LocationModelCopyWith<$Res> get location;
}

/// @nodoc
class __$$ClockEntryModelImplCopyWithImpl<$Res>
    extends _$ClockEntryModelCopyWithImpl<$Res, _$ClockEntryModelImpl>
    implements _$$ClockEntryModelImplCopyWith<$Res> {
  __$$ClockEntryModelImplCopyWithImpl(
      _$ClockEntryModelImpl _value, $Res Function(_$ClockEntryModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ClockEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? action = null,
    Object? timestamp = null,
    Object? location = null,
    Object? notes = freezed,
  }) {
    return _then(_$ClockEntryModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      action: null == action
          ? _value.action
          : action // ignore: cast_nullable_to_non_nullable
              as ClockActionType,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ClockEntryModelImpl implements _ClockEntryModel {
  const _$ClockEntryModelImpl(
      {required this.id,
      required this.action,
      @TimestampConverter() required this.timestamp,
      required this.location,
      this.notes});

  factory _$ClockEntryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClockEntryModelImplFromJson(json);

  @override
  final String id;
  @override
  final ClockActionType action;
  @override
  @TimestampConverter()
  final DateTime timestamp;
  @override
  final LocationModel location;
  @override
  final String? notes;

  @override
  String toString() {
    return 'ClockEntryModel(id: $id, action: $action, timestamp: $timestamp, location: $location, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClockEntryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, action, timestamp, location, notes);

  /// Create a copy of ClockEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClockEntryModelImplCopyWith<_$ClockEntryModelImpl> get copyWith =>
      __$$ClockEntryModelImplCopyWithImpl<_$ClockEntryModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ClockEntryModelImplToJson(
      this,
    );
  }
}

abstract class _ClockEntryModel implements ClockEntryModel {
  const factory _ClockEntryModel(
      {required final String id,
      required final ClockActionType action,
      @TimestampConverter() required final DateTime timestamp,
      required final LocationModel location,
      final String? notes}) = _$ClockEntryModelImpl;

  factory _ClockEntryModel.fromJson(Map<String, dynamic> json) =
      _$ClockEntryModelImpl.fromJson;

  @override
  String get id;
  @override
  ClockActionType get action;
  @override
  @TimestampConverter()
  DateTime get timestamp;
  @override
  LocationModel get location;
  @override
  String? get notes;

  /// Create a copy of ClockEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClockEntryModelImplCopyWith<_$ClockEntryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ClockStatusModel _$ClockStatusModelFromJson(Map<String, dynamic> json) {
  return _ClockStatusModel.fromJson(json);
}

/// @nodoc
mixin _$ClockStatusModel {
  bool get isOnShift => throw _privateConstructorUsedError;
  bool get isOnBreak => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get shiftStartTime => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get breakStartTime => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get lastActionTime => throw _privateConstructorUsedError;
  ClockActionType? get lastAction => throw _privateConstructorUsedError;

  /// Serializes this ClockStatusModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ClockStatusModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClockStatusModelCopyWith<ClockStatusModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClockStatusModelCopyWith<$Res> {
  factory $ClockStatusModelCopyWith(
          ClockStatusModel value, $Res Function(ClockStatusModel) then) =
      _$ClockStatusModelCopyWithImpl<$Res, ClockStatusModel>;
  @useResult
  $Res call(
      {bool isOnShift,
      bool isOnBreak,
      @TimestampConverter() DateTime? shiftStartTime,
      @TimestampConverter() DateTime? breakStartTime,
      @TimestampConverter() DateTime? lastActionTime,
      ClockActionType? lastAction});
}

/// @nodoc
class _$ClockStatusModelCopyWithImpl<$Res, $Val extends ClockStatusModel>
    implements $ClockStatusModelCopyWith<$Res> {
  _$ClockStatusModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ClockStatusModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isOnShift = null,
    Object? isOnBreak = null,
    Object? shiftStartTime = freezed,
    Object? breakStartTime = freezed,
    Object? lastActionTime = freezed,
    Object? lastAction = freezed,
  }) {
    return _then(_value.copyWith(
      isOnShift: null == isOnShift
          ? _value.isOnShift
          : isOnShift // ignore: cast_nullable_to_non_nullable
              as bool,
      isOnBreak: null == isOnBreak
          ? _value.isOnBreak
          : isOnBreak // ignore: cast_nullable_to_non_nullable
              as bool,
      shiftStartTime: freezed == shiftStartTime
          ? _value.shiftStartTime
          : shiftStartTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      breakStartTime: freezed == breakStartTime
          ? _value.breakStartTime
          : breakStartTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastActionTime: freezed == lastActionTime
          ? _value.lastActionTime
          : lastActionTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastAction: freezed == lastAction
          ? _value.lastAction
          : lastAction // ignore: cast_nullable_to_non_nullable
              as ClockActionType?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ClockStatusModelImplCopyWith<$Res>
    implements $ClockStatusModelCopyWith<$Res> {
  factory _$$ClockStatusModelImplCopyWith(_$ClockStatusModelImpl value,
          $Res Function(_$ClockStatusModelImpl) then) =
      __$$ClockStatusModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isOnShift,
      bool isOnBreak,
      @TimestampConverter() DateTime? shiftStartTime,
      @TimestampConverter() DateTime? breakStartTime,
      @TimestampConverter() DateTime? lastActionTime,
      ClockActionType? lastAction});
}

/// @nodoc
class __$$ClockStatusModelImplCopyWithImpl<$Res>
    extends _$ClockStatusModelCopyWithImpl<$Res, _$ClockStatusModelImpl>
    implements _$$ClockStatusModelImplCopyWith<$Res> {
  __$$ClockStatusModelImplCopyWithImpl(_$ClockStatusModelImpl _value,
      $Res Function(_$ClockStatusModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ClockStatusModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isOnShift = null,
    Object? isOnBreak = null,
    Object? shiftStartTime = freezed,
    Object? breakStartTime = freezed,
    Object? lastActionTime = freezed,
    Object? lastAction = freezed,
  }) {
    return _then(_$ClockStatusModelImpl(
      isOnShift: null == isOnShift
          ? _value.isOnShift
          : isOnShift // ignore: cast_nullable_to_non_nullable
              as bool,
      isOnBreak: null == isOnBreak
          ? _value.isOnBreak
          : isOnBreak // ignore: cast_nullable_to_non_nullable
              as bool,
      shiftStartTime: freezed == shiftStartTime
          ? _value.shiftStartTime
          : shiftStartTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      breakStartTime: freezed == breakStartTime
          ? _value.breakStartTime
          : breakStartTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastActionTime: freezed == lastActionTime
          ? _value.lastActionTime
          : lastActionTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastAction: freezed == lastAction
          ? _value.lastAction
          : lastAction // ignore: cast_nullable_to_non_nullable
              as ClockActionType?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ClockStatusModelImpl implements _ClockStatusModel {
  const _$ClockStatusModelImpl(
      {required this.isOnShift,
      required this.isOnBreak,
      @TimestampConverter() this.shiftStartTime,
      @TimestampConverter() this.breakStartTime,
      @TimestampConverter() this.lastActionTime,
      this.lastAction});

  factory _$ClockStatusModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClockStatusModelImplFromJson(json);

  @override
  final bool isOnShift;
  @override
  final bool isOnBreak;
  @override
  @TimestampConverter()
  final DateTime? shiftStartTime;
  @override
  @TimestampConverter()
  final DateTime? breakStartTime;
  @override
  @TimestampConverter()
  final DateTime? lastActionTime;
  @override
  final ClockActionType? lastAction;

  @override
  String toString() {
    return 'ClockStatusModel(isOnShift: $isOnShift, isOnBreak: $isOnBreak, shiftStartTime: $shiftStartTime, breakStartTime: $breakStartTime, lastActionTime: $lastActionTime, lastAction: $lastAction)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClockStatusModelImpl &&
            (identical(other.isOnShift, isOnShift) ||
                other.isOnShift == isOnShift) &&
            (identical(other.isOnBreak, isOnBreak) ||
                other.isOnBreak == isOnBreak) &&
            (identical(other.shiftStartTime, shiftStartTime) ||
                other.shiftStartTime == shiftStartTime) &&
            (identical(other.breakStartTime, breakStartTime) ||
                other.breakStartTime == breakStartTime) &&
            (identical(other.lastActionTime, lastActionTime) ||
                other.lastActionTime == lastActionTime) &&
            (identical(other.lastAction, lastAction) ||
                other.lastAction == lastAction));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isOnShift, isOnBreak,
      shiftStartTime, breakStartTime, lastActionTime, lastAction);

  /// Create a copy of ClockStatusModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClockStatusModelImplCopyWith<_$ClockStatusModelImpl> get copyWith =>
      __$$ClockStatusModelImplCopyWithImpl<_$ClockStatusModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ClockStatusModelImplToJson(
      this,
    );
  }
}

abstract class _ClockStatusModel implements ClockStatusModel {
  const factory _ClockStatusModel(
      {required final bool isOnShift,
      required final bool isOnBreak,
      @TimestampConverter() final DateTime? shiftStartTime,
      @TimestampConverter() final DateTime? breakStartTime,
      @TimestampConverter() final DateTime? lastActionTime,
      final ClockActionType? lastAction}) = _$ClockStatusModelImpl;

  factory _ClockStatusModel.fromJson(Map<String, dynamic> json) =
      _$ClockStatusModelImpl.fromJson;

  @override
  bool get isOnShift;
  @override
  bool get isOnBreak;
  @override
  @TimestampConverter()
  DateTime? get shiftStartTime;
  @override
  @TimestampConverter()
  DateTime? get breakStartTime;
  @override
  @TimestampConverter()
  DateTime? get lastActionTime;
  @override
  ClockActionType? get lastAction;

  /// Create a copy of ClockStatusModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClockStatusModelImplCopyWith<_$ClockStatusModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocationModel _$LocationModelFromJson(Map<String, dynamic> json) {
  return _LocationModel.fromJson(json);
}

/// @nodoc
mixin _$LocationModel {
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  bool get isWithinRange => throw _privateConstructorUsedError;
  double get distanceFromBusiness => throw _privateConstructorUsedError;

  /// Serializes this LocationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationModelCopyWith<LocationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationModelCopyWith<$Res> {
  factory $LocationModelCopyWith(
          LocationModel value, $Res Function(LocationModel) then) =
      _$LocationModelCopyWithImpl<$Res, LocationModel>;
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      String address,
      bool isWithinRange,
      double distanceFromBusiness});
}

/// @nodoc
class _$LocationModelCopyWithImpl<$Res, $Val extends LocationModel>
    implements $LocationModelCopyWith<$Res> {
  _$LocationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? address = null,
    Object? isWithinRange = null,
    Object? distanceFromBusiness = null,
  }) {
    return _then(_value.copyWith(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      isWithinRange: null == isWithinRange
          ? _value.isWithinRange
          : isWithinRange // ignore: cast_nullable_to_non_nullable
              as bool,
      distanceFromBusiness: null == distanceFromBusiness
          ? _value.distanceFromBusiness
          : distanceFromBusiness // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LocationModelImplCopyWith<$Res>
    implements $LocationModelCopyWith<$Res> {
  factory _$$LocationModelImplCopyWith(
          _$LocationModelImpl value, $Res Function(_$LocationModelImpl) then) =
      __$$LocationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      String address,
      bool isWithinRange,
      double distanceFromBusiness});
}

/// @nodoc
class __$$LocationModelImplCopyWithImpl<$Res>
    extends _$LocationModelCopyWithImpl<$Res, _$LocationModelImpl>
    implements _$$LocationModelImplCopyWith<$Res> {
  __$$LocationModelImplCopyWithImpl(
      _$LocationModelImpl _value, $Res Function(_$LocationModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? address = null,
    Object? isWithinRange = null,
    Object? distanceFromBusiness = null,
  }) {
    return _then(_$LocationModelImpl(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      isWithinRange: null == isWithinRange
          ? _value.isWithinRange
          : isWithinRange // ignore: cast_nullable_to_non_nullable
              as bool,
      distanceFromBusiness: null == distanceFromBusiness
          ? _value.distanceFromBusiness
          : distanceFromBusiness // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationModelImpl implements _LocationModel {
  const _$LocationModelImpl(
      {required this.latitude,
      required this.longitude,
      required this.address,
      required this.isWithinRange,
      required this.distanceFromBusiness});

  factory _$LocationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationModelImplFromJson(json);

  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final String address;
  @override
  final bool isWithinRange;
  @override
  final double distanceFromBusiness;

  @override
  String toString() {
    return 'LocationModel(latitude: $latitude, longitude: $longitude, address: $address, isWithinRange: $isWithinRange, distanceFromBusiness: $distanceFromBusiness)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationModelImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.isWithinRange, isWithinRange) ||
                other.isWithinRange == isWithinRange) &&
            (identical(other.distanceFromBusiness, distanceFromBusiness) ||
                other.distanceFromBusiness == distanceFromBusiness));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, latitude, longitude, address,
      isWithinRange, distanceFromBusiness);

  /// Create a copy of LocationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationModelImplCopyWith<_$LocationModelImpl> get copyWith =>
      __$$LocationModelImplCopyWithImpl<_$LocationModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationModelImplToJson(
      this,
    );
  }
}

abstract class _LocationModel implements LocationModel {
  const factory _LocationModel(
      {required final double latitude,
      required final double longitude,
      required final String address,
      required final bool isWithinRange,
      required final double distanceFromBusiness}) = _$LocationModelImpl;

  factory _LocationModel.fromJson(Map<String, dynamic> json) =
      _$LocationModelImpl.fromJson;

  @override
  double get latitude;
  @override
  double get longitude;
  @override
  String get address;
  @override
  bool get isWithinRange;
  @override
  double get distanceFromBusiness;

  /// Create a copy of LocationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationModelImplCopyWith<_$LocationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
