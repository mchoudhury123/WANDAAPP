// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weekly_rota_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WeeklyRotaModel _$WeeklyRotaModelFromJson(Map<String, dynamic> json) {
  return _WeeklyRotaModel.fromJson(json);
}

/// @nodoc
mixin _$WeeklyRotaModel {
  String get id => throw _privateConstructorUsedError;
  String get businessId => throw _privateConstructorUsedError;
  int get month => throw _privateConstructorUsedError;
  int get year => throw _privateConstructorUsedError;
  String get week => throw _privateConstructorUsedError;
  List<StaffRotaModel> get staffRotas => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime get publishedAt => throw _privateConstructorUsedError;
  String get publishedBy => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime get createdAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this WeeklyRotaModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WeeklyRotaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WeeklyRotaModelCopyWith<WeeklyRotaModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WeeklyRotaModelCopyWith<$Res> {
  factory $WeeklyRotaModelCopyWith(
          WeeklyRotaModel value, $Res Function(WeeklyRotaModel) then) =
      _$WeeklyRotaModelCopyWithImpl<$Res, WeeklyRotaModel>;
  @useResult
  $Res call(
      {String id,
      String businessId,
      int month,
      int year,
      String week,
      List<StaffRotaModel> staffRotas,
      @TimestampConverter() DateTime publishedAt,
      String publishedBy,
      @TimestampConverter() DateTime createdAt,
      @TimestampConverter() DateTime updatedAt});
}

/// @nodoc
class _$WeeklyRotaModelCopyWithImpl<$Res, $Val extends WeeklyRotaModel>
    implements $WeeklyRotaModelCopyWith<$Res> {
  _$WeeklyRotaModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WeeklyRotaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? businessId = null,
    Object? month = null,
    Object? year = null,
    Object? week = null,
    Object? staffRotas = null,
    Object? publishedAt = null,
    Object? publishedBy = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      businessId: null == businessId
          ? _value.businessId
          : businessId // ignore: cast_nullable_to_non_nullable
              as String,
      month: null == month
          ? _value.month
          : month // ignore: cast_nullable_to_non_nullable
              as int,
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      week: null == week
          ? _value.week
          : week // ignore: cast_nullable_to_non_nullable
              as String,
      staffRotas: null == staffRotas
          ? _value.staffRotas
          : staffRotas // ignore: cast_nullable_to_non_nullable
              as List<StaffRotaModel>,
      publishedAt: null == publishedAt
          ? _value.publishedAt
          : publishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      publishedBy: null == publishedBy
          ? _value.publishedBy
          : publishedBy // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WeeklyRotaModelImplCopyWith<$Res>
    implements $WeeklyRotaModelCopyWith<$Res> {
  factory _$$WeeklyRotaModelImplCopyWith(_$WeeklyRotaModelImpl value,
          $Res Function(_$WeeklyRotaModelImpl) then) =
      __$$WeeklyRotaModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String businessId,
      int month,
      int year,
      String week,
      List<StaffRotaModel> staffRotas,
      @TimestampConverter() DateTime publishedAt,
      String publishedBy,
      @TimestampConverter() DateTime createdAt,
      @TimestampConverter() DateTime updatedAt});
}

/// @nodoc
class __$$WeeklyRotaModelImplCopyWithImpl<$Res>
    extends _$WeeklyRotaModelCopyWithImpl<$Res, _$WeeklyRotaModelImpl>
    implements _$$WeeklyRotaModelImplCopyWith<$Res> {
  __$$WeeklyRotaModelImplCopyWithImpl(
      _$WeeklyRotaModelImpl _value, $Res Function(_$WeeklyRotaModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of WeeklyRotaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? businessId = null,
    Object? month = null,
    Object? year = null,
    Object? week = null,
    Object? staffRotas = null,
    Object? publishedAt = null,
    Object? publishedBy = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$WeeklyRotaModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      businessId: null == businessId
          ? _value.businessId
          : businessId // ignore: cast_nullable_to_non_nullable
              as String,
      month: null == month
          ? _value.month
          : month // ignore: cast_nullable_to_non_nullable
              as int,
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      week: null == week
          ? _value.week
          : week // ignore: cast_nullable_to_non_nullable
              as String,
      staffRotas: null == staffRotas
          ? _value._staffRotas
          : staffRotas // ignore: cast_nullable_to_non_nullable
              as List<StaffRotaModel>,
      publishedAt: null == publishedAt
          ? _value.publishedAt
          : publishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      publishedBy: null == publishedBy
          ? _value.publishedBy
          : publishedBy // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WeeklyRotaModelImpl implements _WeeklyRotaModel {
  const _$WeeklyRotaModelImpl(
      {required this.id,
      required this.businessId,
      required this.month,
      required this.year,
      required this.week,
      required final List<StaffRotaModel> staffRotas,
      @TimestampConverter() required this.publishedAt,
      required this.publishedBy,
      @TimestampConverter() required this.createdAt,
      @TimestampConverter() required this.updatedAt})
      : _staffRotas = staffRotas;

  factory _$WeeklyRotaModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WeeklyRotaModelImplFromJson(json);

  @override
  final String id;
  @override
  final String businessId;
  @override
  final int month;
  @override
  final int year;
  @override
  final String week;
  final List<StaffRotaModel> _staffRotas;
  @override
  List<StaffRotaModel> get staffRotas {
    if (_staffRotas is EqualUnmodifiableListView) return _staffRotas;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_staffRotas);
  }

  @override
  @TimestampConverter()
  final DateTime publishedAt;
  @override
  final String publishedBy;
  @override
  @TimestampConverter()
  final DateTime createdAt;
  @override
  @TimestampConverter()
  final DateTime updatedAt;

  @override
  String toString() {
    return 'WeeklyRotaModel(id: $id, businessId: $businessId, month: $month, year: $year, week: $week, staffRotas: $staffRotas, publishedAt: $publishedAt, publishedBy: $publishedBy, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WeeklyRotaModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.businessId, businessId) ||
                other.businessId == businessId) &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.year, year) || other.year == year) &&
            (identical(other.week, week) || other.week == week) &&
            const DeepCollectionEquality()
                .equals(other._staffRotas, _staffRotas) &&
            (identical(other.publishedAt, publishedAt) ||
                other.publishedAt == publishedAt) &&
            (identical(other.publishedBy, publishedBy) ||
                other.publishedBy == publishedBy) &&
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
      businessId,
      month,
      year,
      week,
      const DeepCollectionEquality().hash(_staffRotas),
      publishedAt,
      publishedBy,
      createdAt,
      updatedAt);

  /// Create a copy of WeeklyRotaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WeeklyRotaModelImplCopyWith<_$WeeklyRotaModelImpl> get copyWith =>
      __$$WeeklyRotaModelImplCopyWithImpl<_$WeeklyRotaModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WeeklyRotaModelImplToJson(
      this,
    );
  }
}

abstract class _WeeklyRotaModel implements WeeklyRotaModel {
  const factory _WeeklyRotaModel(
          {required final String id,
          required final String businessId,
          required final int month,
          required final int year,
          required final String week,
          required final List<StaffRotaModel> staffRotas,
          @TimestampConverter() required final DateTime publishedAt,
          required final String publishedBy,
          @TimestampConverter() required final DateTime createdAt,
          @TimestampConverter() required final DateTime updatedAt}) =
      _$WeeklyRotaModelImpl;

  factory _WeeklyRotaModel.fromJson(Map<String, dynamic> json) =
      _$WeeklyRotaModelImpl.fromJson;

  @override
  String get id;
  @override
  String get businessId;
  @override
  int get month;
  @override
  int get year;
  @override
  String get week;
  @override
  List<StaffRotaModel> get staffRotas;
  @override
  @TimestampConverter()
  DateTime get publishedAt;
  @override
  String get publishedBy;
  @override
  @TimestampConverter()
  DateTime get createdAt;
  @override
  @TimestampConverter()
  DateTime get updatedAt;

  /// Create a copy of WeeklyRotaModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WeeklyRotaModelImplCopyWith<_$WeeklyRotaModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StaffRotaModel _$StaffRotaModelFromJson(Map<String, dynamic> json) {
  return _StaffRotaModel.fromJson(json);
}

/// @nodoc
mixin _$StaffRotaModel {
  String get staffId => throw _privateConstructorUsedError;
  String get startDate => throw _privateConstructorUsedError;
  List<DayScheduleModel> get schedules => throw _privateConstructorUsedError;

  /// Serializes this StaffRotaModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StaffRotaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StaffRotaModelCopyWith<StaffRotaModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StaffRotaModelCopyWith<$Res> {
  factory $StaffRotaModelCopyWith(
          StaffRotaModel value, $Res Function(StaffRotaModel) then) =
      _$StaffRotaModelCopyWithImpl<$Res, StaffRotaModel>;
  @useResult
  $Res call(
      {String staffId, String startDate, List<DayScheduleModel> schedules});
}

/// @nodoc
class _$StaffRotaModelCopyWithImpl<$Res, $Val extends StaffRotaModel>
    implements $StaffRotaModelCopyWith<$Res> {
  _$StaffRotaModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StaffRotaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? staffId = null,
    Object? startDate = null,
    Object? schedules = null,
  }) {
    return _then(_value.copyWith(
      staffId: null == staffId
          ? _value.staffId
          : staffId // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String,
      schedules: null == schedules
          ? _value.schedules
          : schedules // ignore: cast_nullable_to_non_nullable
              as List<DayScheduleModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StaffRotaModelImplCopyWith<$Res>
    implements $StaffRotaModelCopyWith<$Res> {
  factory _$$StaffRotaModelImplCopyWith(_$StaffRotaModelImpl value,
          $Res Function(_$StaffRotaModelImpl) then) =
      __$$StaffRotaModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String staffId, String startDate, List<DayScheduleModel> schedules});
}

/// @nodoc
class __$$StaffRotaModelImplCopyWithImpl<$Res>
    extends _$StaffRotaModelCopyWithImpl<$Res, _$StaffRotaModelImpl>
    implements _$$StaffRotaModelImplCopyWith<$Res> {
  __$$StaffRotaModelImplCopyWithImpl(
      _$StaffRotaModelImpl _value, $Res Function(_$StaffRotaModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of StaffRotaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? staffId = null,
    Object? startDate = null,
    Object? schedules = null,
  }) {
    return _then(_$StaffRotaModelImpl(
      staffId: null == staffId
          ? _value.staffId
          : staffId // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String,
      schedules: null == schedules
          ? _value._schedules
          : schedules // ignore: cast_nullable_to_non_nullable
              as List<DayScheduleModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StaffRotaModelImpl implements _StaffRotaModel {
  const _$StaffRotaModelImpl(
      {required this.staffId,
      required this.startDate,
      required final List<DayScheduleModel> schedules})
      : _schedules = schedules;

  factory _$StaffRotaModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StaffRotaModelImplFromJson(json);

  @override
  final String staffId;
  @override
  final String startDate;
  final List<DayScheduleModel> _schedules;
  @override
  List<DayScheduleModel> get schedules {
    if (_schedules is EqualUnmodifiableListView) return _schedules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_schedules);
  }

  @override
  String toString() {
    return 'StaffRotaModel(staffId: $staffId, startDate: $startDate, schedules: $schedules)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StaffRotaModelImpl &&
            (identical(other.staffId, staffId) || other.staffId == staffId) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            const DeepCollectionEquality()
                .equals(other._schedules, _schedules));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, staffId, startDate,
      const DeepCollectionEquality().hash(_schedules));

  /// Create a copy of StaffRotaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StaffRotaModelImplCopyWith<_$StaffRotaModelImpl> get copyWith =>
      __$$StaffRotaModelImplCopyWithImpl<_$StaffRotaModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StaffRotaModelImplToJson(
      this,
    );
  }
}

abstract class _StaffRotaModel implements StaffRotaModel {
  const factory _StaffRotaModel(
      {required final String staffId,
      required final String startDate,
      required final List<DayScheduleModel> schedules}) = _$StaffRotaModelImpl;

  factory _StaffRotaModel.fromJson(Map<String, dynamic> json) =
      _$StaffRotaModelImpl.fromJson;

  @override
  String get staffId;
  @override
  String get startDate;
  @override
  List<DayScheduleModel> get schedules;

  /// Create a copy of StaffRotaModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StaffRotaModelImplCopyWith<_$StaffRotaModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DayScheduleModel _$DayScheduleModelFromJson(Map<String, dynamic> json) {
  return _DayScheduleModel.fromJson(json);
}

/// @nodoc
mixin _$DayScheduleModel {
  String get day => throw _privateConstructorUsedError;
  String get startTime => throw _privateConstructorUsedError;
  String get endTime => throw _privateConstructorUsedError;
  bool get isWorking => throw _privateConstructorUsedError;

  /// Serializes this DayScheduleModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DayScheduleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DayScheduleModelCopyWith<DayScheduleModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DayScheduleModelCopyWith<$Res> {
  factory $DayScheduleModelCopyWith(
          DayScheduleModel value, $Res Function(DayScheduleModel) then) =
      _$DayScheduleModelCopyWithImpl<$Res, DayScheduleModel>;
  @useResult
  $Res call({String day, String startTime, String endTime, bool isWorking});
}

/// @nodoc
class _$DayScheduleModelCopyWithImpl<$Res, $Val extends DayScheduleModel>
    implements $DayScheduleModelCopyWith<$Res> {
  _$DayScheduleModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DayScheduleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? isWorking = null,
  }) {
    return _then(_value.copyWith(
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as String,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String,
      endTime: null == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String,
      isWorking: null == isWorking
          ? _value.isWorking
          : isWorking // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DayScheduleModelImplCopyWith<$Res>
    implements $DayScheduleModelCopyWith<$Res> {
  factory _$$DayScheduleModelImplCopyWith(_$DayScheduleModelImpl value,
          $Res Function(_$DayScheduleModelImpl) then) =
      __$$DayScheduleModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String day, String startTime, String endTime, bool isWorking});
}

/// @nodoc
class __$$DayScheduleModelImplCopyWithImpl<$Res>
    extends _$DayScheduleModelCopyWithImpl<$Res, _$DayScheduleModelImpl>
    implements _$$DayScheduleModelImplCopyWith<$Res> {
  __$$DayScheduleModelImplCopyWithImpl(_$DayScheduleModelImpl _value,
      $Res Function(_$DayScheduleModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of DayScheduleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? isWorking = null,
  }) {
    return _then(_$DayScheduleModelImpl(
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as String,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String,
      endTime: null == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String,
      isWorking: null == isWorking
          ? _value.isWorking
          : isWorking // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DayScheduleModelImpl implements _DayScheduleModel {
  const _$DayScheduleModelImpl(
      {required this.day,
      required this.startTime,
      required this.endTime,
      required this.isWorking});

  factory _$DayScheduleModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DayScheduleModelImplFromJson(json);

  @override
  final String day;
  @override
  final String startTime;
  @override
  final String endTime;
  @override
  final bool isWorking;

  @override
  String toString() {
    return 'DayScheduleModel(day: $day, startTime: $startTime, endTime: $endTime, isWorking: $isWorking)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DayScheduleModelImpl &&
            (identical(other.day, day) || other.day == day) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.isWorking, isWorking) ||
                other.isWorking == isWorking));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, day, startTime, endTime, isWorking);

  /// Create a copy of DayScheduleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DayScheduleModelImplCopyWith<_$DayScheduleModelImpl> get copyWith =>
      __$$DayScheduleModelImplCopyWithImpl<_$DayScheduleModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DayScheduleModelImplToJson(
      this,
    );
  }
}

abstract class _DayScheduleModel implements DayScheduleModel {
  const factory _DayScheduleModel(
      {required final String day,
      required final String startTime,
      required final String endTime,
      required final bool isWorking}) = _$DayScheduleModelImpl;

  factory _DayScheduleModel.fromJson(Map<String, dynamic> json) =
      _$DayScheduleModelImpl.fromJson;

  @override
  String get day;
  @override
  String get startTime;
  @override
  String get endTime;
  @override
  bool get isWorking;

  /// Create a copy of DayScheduleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DayScheduleModelImplCopyWith<_$DayScheduleModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$IndividualShiftModel {
  String get staffId => throw _privateConstructorUsedError;
  DateTime get start => throw _privateConstructorUsedError;
  DateTime get end => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get locationName => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Create a copy of IndividualShiftModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IndividualShiftModelCopyWith<IndividualShiftModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndividualShiftModelCopyWith<$Res> {
  factory $IndividualShiftModelCopyWith(IndividualShiftModel value,
          $Res Function(IndividualShiftModel) then) =
      _$IndividualShiftModelCopyWithImpl<$Res, IndividualShiftModel>;
  @useResult
  $Res call(
      {String staffId,
      DateTime start,
      DateTime end,
      String status,
      String? locationName,
      String? notes});
}

/// @nodoc
class _$IndividualShiftModelCopyWithImpl<$Res,
        $Val extends IndividualShiftModel>
    implements $IndividualShiftModelCopyWith<$Res> {
  _$IndividualShiftModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IndividualShiftModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? staffId = null,
    Object? start = null,
    Object? end = null,
    Object? status = null,
    Object? locationName = freezed,
    Object? notes = freezed,
  }) {
    return _then(_value.copyWith(
      staffId: null == staffId
          ? _value.staffId
          : staffId // ignore: cast_nullable_to_non_nullable
              as String,
      start: null == start
          ? _value.start
          : start // ignore: cast_nullable_to_non_nullable
              as DateTime,
      end: null == end
          ? _value.end
          : end // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IndividualShiftModelImplCopyWith<$Res>
    implements $IndividualShiftModelCopyWith<$Res> {
  factory _$$IndividualShiftModelImplCopyWith(_$IndividualShiftModelImpl value,
          $Res Function(_$IndividualShiftModelImpl) then) =
      __$$IndividualShiftModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String staffId,
      DateTime start,
      DateTime end,
      String status,
      String? locationName,
      String? notes});
}

/// @nodoc
class __$$IndividualShiftModelImplCopyWithImpl<$Res>
    extends _$IndividualShiftModelCopyWithImpl<$Res, _$IndividualShiftModelImpl>
    implements _$$IndividualShiftModelImplCopyWith<$Res> {
  __$$IndividualShiftModelImplCopyWithImpl(_$IndividualShiftModelImpl _value,
      $Res Function(_$IndividualShiftModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of IndividualShiftModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? staffId = null,
    Object? start = null,
    Object? end = null,
    Object? status = null,
    Object? locationName = freezed,
    Object? notes = freezed,
  }) {
    return _then(_$IndividualShiftModelImpl(
      staffId: null == staffId
          ? _value.staffId
          : staffId // ignore: cast_nullable_to_non_nullable
              as String,
      start: null == start
          ? _value.start
          : start // ignore: cast_nullable_to_non_nullable
              as DateTime,
      end: null == end
          ? _value.end
          : end // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$IndividualShiftModelImpl implements _IndividualShiftModel {
  const _$IndividualShiftModelImpl(
      {required this.staffId,
      required this.start,
      required this.end,
      required this.status,
      this.locationName,
      this.notes});

  @override
  final String staffId;
  @override
  final DateTime start;
  @override
  final DateTime end;
  @override
  final String status;
  @override
  final String? locationName;
  @override
  final String? notes;

  @override
  String toString() {
    return 'IndividualShiftModel(staffId: $staffId, start: $start, end: $end, status: $status, locationName: $locationName, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndividualShiftModelImpl &&
            (identical(other.staffId, staffId) || other.staffId == staffId) &&
            (identical(other.start, start) || other.start == start) &&
            (identical(other.end, end) || other.end == end) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, staffId, start, end, status, locationName, notes);

  /// Create a copy of IndividualShiftModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IndividualShiftModelImplCopyWith<_$IndividualShiftModelImpl>
      get copyWith =>
          __$$IndividualShiftModelImplCopyWithImpl<_$IndividualShiftModelImpl>(
              this, _$identity);
}

abstract class _IndividualShiftModel implements IndividualShiftModel {
  const factory _IndividualShiftModel(
      {required final String staffId,
      required final DateTime start,
      required final DateTime end,
      required final String status,
      final String? locationName,
      final String? notes}) = _$IndividualShiftModelImpl;

  @override
  String get staffId;
  @override
  DateTime get start;
  @override
  DateTime get end;
  @override
  String get status;
  @override
  String? get locationName;
  @override
  String? get notes;

  /// Create a copy of IndividualShiftModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IndividualShiftModelImplCopyWith<_$IndividualShiftModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
