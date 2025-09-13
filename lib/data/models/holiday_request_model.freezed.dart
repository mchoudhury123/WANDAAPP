// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'holiday_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

HolidayRequestModel _$HolidayRequestModelFromJson(Map<String, dynamic> json) {
  return _HolidayRequestModel.fromJson(json);
}

/// @nodoc
mixin _$HolidayRequestModel {
  String get id => throw _privateConstructorUsedError;
  String get staffId => throw _privateConstructorUsedError;
  String get staffName => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime get startDate => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime get endDate => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  String get status =>
      throw _privateConstructorUsedError; // pending, approved, rejected
  String? get managerNotes => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this HolidayRequestModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HolidayRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HolidayRequestModelCopyWith<HolidayRequestModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HolidayRequestModelCopyWith<$Res> {
  factory $HolidayRequestModelCopyWith(
    HolidayRequestModel value,
    $Res Function(HolidayRequestModel) then,
  ) = _$HolidayRequestModelCopyWithImpl<$Res, HolidayRequestModel>;
  @useResult
  $Res call({
    String id,
    String staffId,
    String staffName,
    @TimestampConverter() DateTime startDate,
    @TimestampConverter() DateTime endDate,
    String reason,
    String status,
    String? managerNotes,
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? updatedAt,
  });
}

/// @nodoc
class _$HolidayRequestModelCopyWithImpl<$Res, $Val extends HolidayRequestModel>
    implements $HolidayRequestModelCopyWith<$Res> {
  _$HolidayRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HolidayRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? staffId = null,
    Object? staffName = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? reason = null,
    Object? status = null,
    Object? managerNotes = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id:
                null == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as String,
            staffId:
                null == staffId
                    ? _value.staffId
                    : staffId // ignore: cast_nullable_to_non_nullable
                        as String,
            staffName:
                null == staffName
                    ? _value.staffName
                    : staffName // ignore: cast_nullable_to_non_nullable
                        as String,
            startDate:
                null == startDate
                    ? _value.startDate
                    : startDate // ignore: cast_nullable_to_non_nullable
                        as DateTime,
            endDate:
                null == endDate
                    ? _value.endDate
                    : endDate // ignore: cast_nullable_to_non_nullable
                        as DateTime,
            reason:
                null == reason
                    ? _value.reason
                    : reason // ignore: cast_nullable_to_non_nullable
                        as String,
            status:
                null == status
                    ? _value.status
                    : status // ignore: cast_nullable_to_non_nullable
                        as String,
            managerNotes:
                freezed == managerNotes
                    ? _value.managerNotes
                    : managerNotes // ignore: cast_nullable_to_non_nullable
                        as String?,
            createdAt:
                freezed == createdAt
                    ? _value.createdAt
                    : createdAt // ignore: cast_nullable_to_non_nullable
                        as DateTime?,
            updatedAt:
                freezed == updatedAt
                    ? _value.updatedAt
                    : updatedAt // ignore: cast_nullable_to_non_nullable
                        as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HolidayRequestModelImplCopyWith<$Res>
    implements $HolidayRequestModelCopyWith<$Res> {
  factory _$$HolidayRequestModelImplCopyWith(
    _$HolidayRequestModelImpl value,
    $Res Function(_$HolidayRequestModelImpl) then,
  ) = __$$HolidayRequestModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String staffId,
    String staffName,
    @TimestampConverter() DateTime startDate,
    @TimestampConverter() DateTime endDate,
    String reason,
    String status,
    String? managerNotes,
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? updatedAt,
  });
}

/// @nodoc
class __$$HolidayRequestModelImplCopyWithImpl<$Res>
    extends _$HolidayRequestModelCopyWithImpl<$Res, _$HolidayRequestModelImpl>
    implements _$$HolidayRequestModelImplCopyWith<$Res> {
  __$$HolidayRequestModelImplCopyWithImpl(
    _$HolidayRequestModelImpl _value,
    $Res Function(_$HolidayRequestModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HolidayRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? staffId = null,
    Object? staffName = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? reason = null,
    Object? status = null,
    Object? managerNotes = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$HolidayRequestModelImpl(
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as String,
        staffId:
            null == staffId
                ? _value.staffId
                : staffId // ignore: cast_nullable_to_non_nullable
                    as String,
        staffName:
            null == staffName
                ? _value.staffName
                : staffName // ignore: cast_nullable_to_non_nullable
                    as String,
        startDate:
            null == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                    as DateTime,
        endDate:
            null == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                    as DateTime,
        reason:
            null == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                    as String,
        status:
            null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                    as String,
        managerNotes:
            freezed == managerNotes
                ? _value.managerNotes
                : managerNotes // ignore: cast_nullable_to_non_nullable
                    as String?,
        createdAt:
            freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                    as DateTime?,
        updatedAt:
            freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                    as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$HolidayRequestModelImpl implements _HolidayRequestModel {
  const _$HolidayRequestModelImpl({
    required this.id,
    required this.staffId,
    required this.staffName,
    @TimestampConverter() required this.startDate,
    @TimestampConverter() required this.endDate,
    required this.reason,
    required this.status,
    this.managerNotes,
    @TimestampConverter() this.createdAt,
    @TimestampConverter() this.updatedAt,
  });

  factory _$HolidayRequestModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$HolidayRequestModelImplFromJson(json);

  @override
  final String id;
  @override
  final String staffId;
  @override
  final String staffName;
  @override
  @TimestampConverter()
  final DateTime startDate;
  @override
  @TimestampConverter()
  final DateTime endDate;
  @override
  final String reason;
  @override
  final String status;
  // pending, approved, rejected
  @override
  final String? managerNotes;
  @override
  @TimestampConverter()
  final DateTime? createdAt;
  @override
  @TimestampConverter()
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'HolidayRequestModel(id: $id, staffId: $staffId, staffName: $staffName, startDate: $startDate, endDate: $endDate, reason: $reason, status: $status, managerNotes: $managerNotes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HolidayRequestModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.staffId, staffId) || other.staffId == staffId) &&
            (identical(other.staffName, staffName) ||
                other.staffName == staffName) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.managerNotes, managerNotes) ||
                other.managerNotes == managerNotes) &&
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
    staffName,
    startDate,
    endDate,
    reason,
    status,
    managerNotes,
    createdAt,
    updatedAt,
  );

  /// Create a copy of HolidayRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HolidayRequestModelImplCopyWith<_$HolidayRequestModelImpl> get copyWith =>
      __$$HolidayRequestModelImplCopyWithImpl<_$HolidayRequestModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$HolidayRequestModelImplToJson(this);
  }
}

abstract class _HolidayRequestModel implements HolidayRequestModel {
  const factory _HolidayRequestModel({
    required final String id,
    required final String staffId,
    required final String staffName,
    @TimestampConverter() required final DateTime startDate,
    @TimestampConverter() required final DateTime endDate,
    required final String reason,
    required final String status,
    final String? managerNotes,
    @TimestampConverter() final DateTime? createdAt,
    @TimestampConverter() final DateTime? updatedAt,
  }) = _$HolidayRequestModelImpl;

  factory _HolidayRequestModel.fromJson(Map<String, dynamic> json) =
      _$HolidayRequestModelImpl.fromJson;

  @override
  String get id;
  @override
  String get staffId;
  @override
  String get staffName;
  @override
  @TimestampConverter()
  DateTime get startDate;
  @override
  @TimestampConverter()
  DateTime get endDate;
  @override
  String get reason;
  @override
  String get status; // pending, approved, rejected
  @override
  String? get managerNotes;
  @override
  @TimestampConverter()
  DateTime? get createdAt;
  @override
  @TimestampConverter()
  DateTime? get updatedAt;

  /// Create a copy of HolidayRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HolidayRequestModelImplCopyWith<_$HolidayRequestModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
