// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payroll_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PayrollModel _$PayrollModelFromJson(Map<String, dynamic> json) {
  return _PayrollModel.fromJson(json);
}

/// @nodoc
mixin _$PayrollModel {
  String get id => throw _privateConstructorUsedError;
  String get staffId => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime get periodStart => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime get periodEnd => throw _privateConstructorUsedError;
  double get gross => throw _privateConstructorUsedError;
  double get net => throw _privateConstructorUsedError;
  double get commission => throw _privateConstructorUsedError;
  double get tips => throw _privateConstructorUsedError;
  double get deductions => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError; // 'QAR'
  String? get payslipUrl => throw _privateConstructorUsedError;
  String? get status =>
      throw _privateConstructorUsedError; // 'pending', 'approved', 'paid'
  String? get notes => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this PayrollModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PayrollModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PayrollModelCopyWith<PayrollModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PayrollModelCopyWith<$Res> {
  factory $PayrollModelCopyWith(
    PayrollModel value,
    $Res Function(PayrollModel) then,
  ) = _$PayrollModelCopyWithImpl<$Res, PayrollModel>;
  @useResult
  $Res call({
    String id,
    String staffId,
    @TimestampConverter() DateTime periodStart,
    @TimestampConverter() DateTime periodEnd,
    double gross,
    double net,
    double commission,
    double tips,
    double deductions,
    String currency,
    String? payslipUrl,
    String? status,
    String? notes,
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? updatedAt,
  });
}

/// @nodoc
class _$PayrollModelCopyWithImpl<$Res, $Val extends PayrollModel>
    implements $PayrollModelCopyWith<$Res> {
  _$PayrollModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PayrollModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? staffId = null,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? gross = null,
    Object? net = null,
    Object? commission = null,
    Object? tips = null,
    Object? deductions = null,
    Object? currency = null,
    Object? payslipUrl = freezed,
    Object? status = freezed,
    Object? notes = freezed,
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
            periodStart:
                null == periodStart
                    ? _value.periodStart
                    : periodStart // ignore: cast_nullable_to_non_nullable
                        as DateTime,
            periodEnd:
                null == periodEnd
                    ? _value.periodEnd
                    : periodEnd // ignore: cast_nullable_to_non_nullable
                        as DateTime,
            gross:
                null == gross
                    ? _value.gross
                    : gross // ignore: cast_nullable_to_non_nullable
                        as double,
            net:
                null == net
                    ? _value.net
                    : net // ignore: cast_nullable_to_non_nullable
                        as double,
            commission:
                null == commission
                    ? _value.commission
                    : commission // ignore: cast_nullable_to_non_nullable
                        as double,
            tips:
                null == tips
                    ? _value.tips
                    : tips // ignore: cast_nullable_to_non_nullable
                        as double,
            deductions:
                null == deductions
                    ? _value.deductions
                    : deductions // ignore: cast_nullable_to_non_nullable
                        as double,
            currency:
                null == currency
                    ? _value.currency
                    : currency // ignore: cast_nullable_to_non_nullable
                        as String,
            payslipUrl:
                freezed == payslipUrl
                    ? _value.payslipUrl
                    : payslipUrl // ignore: cast_nullable_to_non_nullable
                        as String?,
            status:
                freezed == status
                    ? _value.status
                    : status // ignore: cast_nullable_to_non_nullable
                        as String?,
            notes:
                freezed == notes
                    ? _value.notes
                    : notes // ignore: cast_nullable_to_non_nullable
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
abstract class _$$PayrollModelImplCopyWith<$Res>
    implements $PayrollModelCopyWith<$Res> {
  factory _$$PayrollModelImplCopyWith(
    _$PayrollModelImpl value,
    $Res Function(_$PayrollModelImpl) then,
  ) = __$$PayrollModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String staffId,
    @TimestampConverter() DateTime periodStart,
    @TimestampConverter() DateTime periodEnd,
    double gross,
    double net,
    double commission,
    double tips,
    double deductions,
    String currency,
    String? payslipUrl,
    String? status,
    String? notes,
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? updatedAt,
  });
}

/// @nodoc
class __$$PayrollModelImplCopyWithImpl<$Res>
    extends _$PayrollModelCopyWithImpl<$Res, _$PayrollModelImpl>
    implements _$$PayrollModelImplCopyWith<$Res> {
  __$$PayrollModelImplCopyWithImpl(
    _$PayrollModelImpl _value,
    $Res Function(_$PayrollModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PayrollModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? staffId = null,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? gross = null,
    Object? net = null,
    Object? commission = null,
    Object? tips = null,
    Object? deductions = null,
    Object? currency = null,
    Object? payslipUrl = freezed,
    Object? status = freezed,
    Object? notes = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$PayrollModelImpl(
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
        periodStart:
            null == periodStart
                ? _value.periodStart
                : periodStart // ignore: cast_nullable_to_non_nullable
                    as DateTime,
        periodEnd:
            null == periodEnd
                ? _value.periodEnd
                : periodEnd // ignore: cast_nullable_to_non_nullable
                    as DateTime,
        gross:
            null == gross
                ? _value.gross
                : gross // ignore: cast_nullable_to_non_nullable
                    as double,
        net:
            null == net
                ? _value.net
                : net // ignore: cast_nullable_to_non_nullable
                    as double,
        commission:
            null == commission
                ? _value.commission
                : commission // ignore: cast_nullable_to_non_nullable
                    as double,
        tips:
            null == tips
                ? _value.tips
                : tips // ignore: cast_nullable_to_non_nullable
                    as double,
        deductions:
            null == deductions
                ? _value.deductions
                : deductions // ignore: cast_nullable_to_non_nullable
                    as double,
        currency:
            null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                    as String,
        payslipUrl:
            freezed == payslipUrl
                ? _value.payslipUrl
                : payslipUrl // ignore: cast_nullable_to_non_nullable
                    as String?,
        status:
            freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                    as String?,
        notes:
            freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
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
class _$PayrollModelImpl implements _PayrollModel {
  const _$PayrollModelImpl({
    required this.id,
    required this.staffId,
    @TimestampConverter() required this.periodStart,
    @TimestampConverter() required this.periodEnd,
    required this.gross,
    required this.net,
    required this.commission,
    required this.tips,
    required this.deductions,
    required this.currency,
    this.payslipUrl,
    this.status,
    this.notes,
    @TimestampConverter() this.createdAt,
    @TimestampConverter() this.updatedAt,
  });

  factory _$PayrollModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PayrollModelImplFromJson(json);

  @override
  final String id;
  @override
  final String staffId;
  @override
  @TimestampConverter()
  final DateTime periodStart;
  @override
  @TimestampConverter()
  final DateTime periodEnd;
  @override
  final double gross;
  @override
  final double net;
  @override
  final double commission;
  @override
  final double tips;
  @override
  final double deductions;
  @override
  final String currency;
  // 'QAR'
  @override
  final String? payslipUrl;
  @override
  final String? status;
  // 'pending', 'approved', 'paid'
  @override
  final String? notes;
  @override
  @TimestampConverter()
  final DateTime? createdAt;
  @override
  @TimestampConverter()
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'PayrollModel(id: $id, staffId: $staffId, periodStart: $periodStart, periodEnd: $periodEnd, gross: $gross, net: $net, commission: $commission, tips: $tips, deductions: $deductions, currency: $currency, payslipUrl: $payslipUrl, status: $status, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PayrollModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.staffId, staffId) || other.staffId == staffId) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.periodEnd, periodEnd) ||
                other.periodEnd == periodEnd) &&
            (identical(other.gross, gross) || other.gross == gross) &&
            (identical(other.net, net) || other.net == net) &&
            (identical(other.commission, commission) ||
                other.commission == commission) &&
            (identical(other.tips, tips) || other.tips == tips) &&
            (identical(other.deductions, deductions) ||
                other.deductions == deductions) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.payslipUrl, payslipUrl) ||
                other.payslipUrl == payslipUrl) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notes, notes) || other.notes == notes) &&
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
    periodStart,
    periodEnd,
    gross,
    net,
    commission,
    tips,
    deductions,
    currency,
    payslipUrl,
    status,
    notes,
    createdAt,
    updatedAt,
  );

  /// Create a copy of PayrollModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PayrollModelImplCopyWith<_$PayrollModelImpl> get copyWith =>
      __$$PayrollModelImplCopyWithImpl<_$PayrollModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PayrollModelImplToJson(this);
  }
}

abstract class _PayrollModel implements PayrollModel {
  const factory _PayrollModel({
    required final String id,
    required final String staffId,
    @TimestampConverter() required final DateTime periodStart,
    @TimestampConverter() required final DateTime periodEnd,
    required final double gross,
    required final double net,
    required final double commission,
    required final double tips,
    required final double deductions,
    required final String currency,
    final String? payslipUrl,
    final String? status,
    final String? notes,
    @TimestampConverter() final DateTime? createdAt,
    @TimestampConverter() final DateTime? updatedAt,
  }) = _$PayrollModelImpl;

  factory _PayrollModel.fromJson(Map<String, dynamic> json) =
      _$PayrollModelImpl.fromJson;

  @override
  String get id;
  @override
  String get staffId;
  @override
  @TimestampConverter()
  DateTime get periodStart;
  @override
  @TimestampConverter()
  DateTime get periodEnd;
  @override
  double get gross;
  @override
  double get net;
  @override
  double get commission;
  @override
  double get tips;
  @override
  double get deductions;
  @override
  String get currency; // 'QAR'
  @override
  String? get payslipUrl;
  @override
  String? get status; // 'pending', 'approved', 'paid'
  @override
  String? get notes;
  @override
  @TimestampConverter()
  DateTime? get createdAt;
  @override
  @TimestampConverter()
  DateTime? get updatedAt;

  /// Create a copy of PayrollModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PayrollModelImplCopyWith<_$PayrollModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
