// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appointment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AppointmentModel _$AppointmentModelFromJson(Map<String, dynamic> json) {
  return _AppointmentModel.fromJson(json);
}

/// @nodoc
mixin _$AppointmentModel {
  String get id => throw _privateConstructorUsedError;
  String? get clientName =>
      throw _privateConstructorUsedError; // Made nullable to handle missing data
  String? get clientPhone => throw _privateConstructorUsedError;
  String? get clientEmail => throw _privateConstructorUsedError;
  String? get service =>
      throw _privateConstructorUsedError; // Made nullable to handle missing data
  List<String> get services =>
      throw _privateConstructorUsedError; // Default to empty list
  @TimestampConverter()
  DateTime? get appointmentDate =>
      throw _privateConstructorUsedError; // Made nullable
  @TimestampConverter()
  DateTime? get startTime =>
      throw _privateConstructorUsedError; // Made nullable
  @TimestampConverter()
  DateTime? get endTime => throw _privateConstructorUsedError; // Made nullable
  String? get staffId => throw _privateConstructorUsedError; // Made nullable
  String? get staffName => throw _privateConstructorUsedError;
  String? get businessId => throw _privateConstructorUsedError;
  AppointmentStatus get status =>
      throw _privateConstructorUsedError; // Default status
  String? get station => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  double? get totalPrice => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError; // Default currency
  bool get isWalkIn => throw _privateConstructorUsedError; // Default to false
  String? get source =>
      throw _privateConstructorUsedError; // online, phone, walk-in
  @TimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this AppointmentModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppointmentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppointmentModelCopyWith<AppointmentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppointmentModelCopyWith<$Res> {
  factory $AppointmentModelCopyWith(
          AppointmentModel value, $Res Function(AppointmentModel) then) =
      _$AppointmentModelCopyWithImpl<$Res, AppointmentModel>;
  @useResult
  $Res call(
      {String id,
      String? clientName,
      String? clientPhone,
      String? clientEmail,
      String? service,
      List<String> services,
      @TimestampConverter() DateTime? appointmentDate,
      @TimestampConverter() DateTime? startTime,
      @TimestampConverter() DateTime? endTime,
      String? staffId,
      String? staffName,
      String? businessId,
      AppointmentStatus status,
      String? station,
      String? notes,
      double? totalPrice,
      String currency,
      bool isWalkIn,
      String? source,
      @TimestampConverter() DateTime? createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class _$AppointmentModelCopyWithImpl<$Res, $Val extends AppointmentModel>
    implements $AppointmentModelCopyWith<$Res> {
  _$AppointmentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppointmentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? clientName = freezed,
    Object? clientPhone = freezed,
    Object? clientEmail = freezed,
    Object? service = freezed,
    Object? services = null,
    Object? appointmentDate = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? staffId = freezed,
    Object? staffName = freezed,
    Object? businessId = freezed,
    Object? status = null,
    Object? station = freezed,
    Object? notes = freezed,
    Object? totalPrice = freezed,
    Object? currency = null,
    Object? isWalkIn = null,
    Object? source = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      clientName: freezed == clientName
          ? _value.clientName
          : clientName // ignore: cast_nullable_to_non_nullable
              as String?,
      clientPhone: freezed == clientPhone
          ? _value.clientPhone
          : clientPhone // ignore: cast_nullable_to_non_nullable
              as String?,
      clientEmail: freezed == clientEmail
          ? _value.clientEmail
          : clientEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      service: freezed == service
          ? _value.service
          : service // ignore: cast_nullable_to_non_nullable
              as String?,
      services: null == services
          ? _value.services
          : services // ignore: cast_nullable_to_non_nullable
              as List<String>,
      appointmentDate: freezed == appointmentDate
          ? _value.appointmentDate
          : appointmentDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      startTime: freezed == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endTime: freezed == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      staffId: freezed == staffId
          ? _value.staffId
          : staffId // ignore: cast_nullable_to_non_nullable
              as String?,
      staffName: freezed == staffName
          ? _value.staffName
          : staffName // ignore: cast_nullable_to_non_nullable
              as String?,
      businessId: freezed == businessId
          ? _value.businessId
          : businessId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as AppointmentStatus,
      station: freezed == station
          ? _value.station
          : station // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      totalPrice: freezed == totalPrice
          ? _value.totalPrice
          : totalPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      isWalkIn: null == isWalkIn
          ? _value.isWalkIn
          : isWalkIn // ignore: cast_nullable_to_non_nullable
              as bool,
      source: freezed == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String?,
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
}

/// @nodoc
abstract class _$$AppointmentModelImplCopyWith<$Res>
    implements $AppointmentModelCopyWith<$Res> {
  factory _$$AppointmentModelImplCopyWith(_$AppointmentModelImpl value,
          $Res Function(_$AppointmentModelImpl) then) =
      __$$AppointmentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? clientName,
      String? clientPhone,
      String? clientEmail,
      String? service,
      List<String> services,
      @TimestampConverter() DateTime? appointmentDate,
      @TimestampConverter() DateTime? startTime,
      @TimestampConverter() DateTime? endTime,
      String? staffId,
      String? staffName,
      String? businessId,
      AppointmentStatus status,
      String? station,
      String? notes,
      double? totalPrice,
      String currency,
      bool isWalkIn,
      String? source,
      @TimestampConverter() DateTime? createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class __$$AppointmentModelImplCopyWithImpl<$Res>
    extends _$AppointmentModelCopyWithImpl<$Res, _$AppointmentModelImpl>
    implements _$$AppointmentModelImplCopyWith<$Res> {
  __$$AppointmentModelImplCopyWithImpl(_$AppointmentModelImpl _value,
      $Res Function(_$AppointmentModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of AppointmentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? clientName = freezed,
    Object? clientPhone = freezed,
    Object? clientEmail = freezed,
    Object? service = freezed,
    Object? services = null,
    Object? appointmentDate = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? staffId = freezed,
    Object? staffName = freezed,
    Object? businessId = freezed,
    Object? status = null,
    Object? station = freezed,
    Object? notes = freezed,
    Object? totalPrice = freezed,
    Object? currency = null,
    Object? isWalkIn = null,
    Object? source = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$AppointmentModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      clientName: freezed == clientName
          ? _value.clientName
          : clientName // ignore: cast_nullable_to_non_nullable
              as String?,
      clientPhone: freezed == clientPhone
          ? _value.clientPhone
          : clientPhone // ignore: cast_nullable_to_non_nullable
              as String?,
      clientEmail: freezed == clientEmail
          ? _value.clientEmail
          : clientEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      service: freezed == service
          ? _value.service
          : service // ignore: cast_nullable_to_non_nullable
              as String?,
      services: null == services
          ? _value._services
          : services // ignore: cast_nullable_to_non_nullable
              as List<String>,
      appointmentDate: freezed == appointmentDate
          ? _value.appointmentDate
          : appointmentDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      startTime: freezed == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endTime: freezed == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      staffId: freezed == staffId
          ? _value.staffId
          : staffId // ignore: cast_nullable_to_non_nullable
              as String?,
      staffName: freezed == staffName
          ? _value.staffName
          : staffName // ignore: cast_nullable_to_non_nullable
              as String?,
      businessId: freezed == businessId
          ? _value.businessId
          : businessId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as AppointmentStatus,
      station: freezed == station
          ? _value.station
          : station // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      totalPrice: freezed == totalPrice
          ? _value.totalPrice
          : totalPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      isWalkIn: null == isWalkIn
          ? _value.isWalkIn
          : isWalkIn // ignore: cast_nullable_to_non_nullable
              as bool,
      source: freezed == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String?,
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
class _$AppointmentModelImpl implements _AppointmentModel {
  const _$AppointmentModelImpl(
      {required this.id,
      this.clientName,
      this.clientPhone,
      this.clientEmail,
      this.service,
      final List<String> services = const [],
      @TimestampConverter() this.appointmentDate,
      @TimestampConverter() this.startTime,
      @TimestampConverter() this.endTime,
      this.staffId,
      this.staffName,
      this.businessId,
      this.status = AppointmentStatus.pending,
      this.station,
      this.notes,
      this.totalPrice,
      this.currency = 'QAR',
      this.isWalkIn = false,
      this.source,
      @TimestampConverter() this.createdAt,
      @TimestampConverter() this.updatedAt})
      : _services = services;

  factory _$AppointmentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppointmentModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? clientName;
// Made nullable to handle missing data
  @override
  final String? clientPhone;
  @override
  final String? clientEmail;
  @override
  final String? service;
// Made nullable to handle missing data
  final List<String> _services;
// Made nullable to handle missing data
  @override
  @JsonKey()
  List<String> get services {
    if (_services is EqualUnmodifiableListView) return _services;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_services);
  }

// Default to empty list
  @override
  @TimestampConverter()
  final DateTime? appointmentDate;
// Made nullable
  @override
  @TimestampConverter()
  final DateTime? startTime;
// Made nullable
  @override
  @TimestampConverter()
  final DateTime? endTime;
// Made nullable
  @override
  final String? staffId;
// Made nullable
  @override
  final String? staffName;
  @override
  final String? businessId;
  @override
  @JsonKey()
  final AppointmentStatus status;
// Default status
  @override
  final String? station;
  @override
  final String? notes;
  @override
  final double? totalPrice;
  @override
  @JsonKey()
  final String currency;
// Default currency
  @override
  @JsonKey()
  final bool isWalkIn;
// Default to false
  @override
  final String? source;
// online, phone, walk-in
  @override
  @TimestampConverter()
  final DateTime? createdAt;
  @override
  @TimestampConverter()
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'AppointmentModel(id: $id, clientName: $clientName, clientPhone: $clientPhone, clientEmail: $clientEmail, service: $service, services: $services, appointmentDate: $appointmentDate, startTime: $startTime, endTime: $endTime, staffId: $staffId, staffName: $staffName, businessId: $businessId, status: $status, station: $station, notes: $notes, totalPrice: $totalPrice, currency: $currency, isWalkIn: $isWalkIn, source: $source, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppointmentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.clientPhone, clientPhone) ||
                other.clientPhone == clientPhone) &&
            (identical(other.clientEmail, clientEmail) ||
                other.clientEmail == clientEmail) &&
            (identical(other.service, service) || other.service == service) &&
            const DeepCollectionEquality().equals(other._services, _services) &&
            (identical(other.appointmentDate, appointmentDate) ||
                other.appointmentDate == appointmentDate) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.staffId, staffId) || other.staffId == staffId) &&
            (identical(other.staffName, staffName) ||
                other.staffName == staffName) &&
            (identical(other.businessId, businessId) ||
                other.businessId == businessId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.station, station) || other.station == station) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.totalPrice, totalPrice) ||
                other.totalPrice == totalPrice) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.isWalkIn, isWalkIn) ||
                other.isWalkIn == isWalkIn) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        clientName,
        clientPhone,
        clientEmail,
        service,
        const DeepCollectionEquality().hash(_services),
        appointmentDate,
        startTime,
        endTime,
        staffId,
        staffName,
        businessId,
        status,
        station,
        notes,
        totalPrice,
        currency,
        isWalkIn,
        source,
        createdAt,
        updatedAt
      ]);

  /// Create a copy of AppointmentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppointmentModelImplCopyWith<_$AppointmentModelImpl> get copyWith =>
      __$$AppointmentModelImplCopyWithImpl<_$AppointmentModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AppointmentModelImplToJson(
      this,
    );
  }
}

abstract class _AppointmentModel implements AppointmentModel {
  const factory _AppointmentModel(
          {required final String id,
          final String? clientName,
          final String? clientPhone,
          final String? clientEmail,
          final String? service,
          final List<String> services,
          @TimestampConverter() final DateTime? appointmentDate,
          @TimestampConverter() final DateTime? startTime,
          @TimestampConverter() final DateTime? endTime,
          final String? staffId,
          final String? staffName,
          final String? businessId,
          final AppointmentStatus status,
          final String? station,
          final String? notes,
          final double? totalPrice,
          final String currency,
          final bool isWalkIn,
          final String? source,
          @TimestampConverter() final DateTime? createdAt,
          @TimestampConverter() final DateTime? updatedAt}) =
      _$AppointmentModelImpl;

  factory _AppointmentModel.fromJson(Map<String, dynamic> json) =
      _$AppointmentModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get clientName; // Made nullable to handle missing data
  @override
  String? get clientPhone;
  @override
  String? get clientEmail;
  @override
  String? get service; // Made nullable to handle missing data
  @override
  List<String> get services; // Default to empty list
  @override
  @TimestampConverter()
  DateTime? get appointmentDate; // Made nullable
  @override
  @TimestampConverter()
  DateTime? get startTime; // Made nullable
  @override
  @TimestampConverter()
  DateTime? get endTime; // Made nullable
  @override
  String? get staffId; // Made nullable
  @override
  String? get staffName;
  @override
  String? get businessId;
  @override
  AppointmentStatus get status; // Default status
  @override
  String? get station;
  @override
  String? get notes;
  @override
  double? get totalPrice;
  @override
  String get currency; // Default currency
  @override
  bool get isWalkIn; // Default to false
  @override
  String? get source; // online, phone, walk-in
  @override
  @TimestampConverter()
  DateTime? get createdAt;
  @override
  @TimestampConverter()
  DateTime? get updatedAt;

  /// Create a copy of AppointmentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppointmentModelImplCopyWith<_$AppointmentModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
