// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timeclock_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TimeClockModel _$TimeClockModelFromJson(Map<String, dynamic> json) {
  return _TimeClockModel.fromJson(json);
}

/// @nodoc
mixin _$TimeClockModel {
  String get id => throw _privateConstructorUsedError;
  String get staffId => throw _privateConstructorUsedError;
  String? get shiftId => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError; // 'in' or 'out'
  @TimestampConverter()
  DateTime get timestamp => throw _privateConstructorUsedError;
  String get worksiteId => throw _privateConstructorUsedError;
  GeoLocation get geo => throw _privateConstructorUsedError;
  String get method =>
      throw _privateConstructorUsedError; // 'mobile', 'web', 'manual'
  String? get notes => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this TimeClockModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TimeClockModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TimeClockModelCopyWith<TimeClockModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TimeClockModelCopyWith<$Res> {
  factory $TimeClockModelCopyWith(
    TimeClockModel value,
    $Res Function(TimeClockModel) then,
  ) = _$TimeClockModelCopyWithImpl<$Res, TimeClockModel>;
  @useResult
  $Res call({
    String id,
    String staffId,
    String? shiftId,
    String type,
    @TimestampConverter() DateTime timestamp,
    String worksiteId,
    GeoLocation geo,
    String method,
    String? notes,
    @TimestampConverter() DateTime? createdAt,
  });

  $GeoLocationCopyWith<$Res> get geo;
}

/// @nodoc
class _$TimeClockModelCopyWithImpl<$Res, $Val extends TimeClockModel>
    implements $TimeClockModelCopyWith<$Res> {
  _$TimeClockModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TimeClockModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? staffId = null,
    Object? shiftId = freezed,
    Object? type = null,
    Object? timestamp = null,
    Object? worksiteId = null,
    Object? geo = null,
    Object? method = null,
    Object? notes = freezed,
    Object? createdAt = freezed,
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
            shiftId:
                freezed == shiftId
                    ? _value.shiftId
                    : shiftId // ignore: cast_nullable_to_non_nullable
                        as String?,
            type:
                null == type
                    ? _value.type
                    : type // ignore: cast_nullable_to_non_nullable
                        as String,
            timestamp:
                null == timestamp
                    ? _value.timestamp
                    : timestamp // ignore: cast_nullable_to_non_nullable
                        as DateTime,
            worksiteId:
                null == worksiteId
                    ? _value.worksiteId
                    : worksiteId // ignore: cast_nullable_to_non_nullable
                        as String,
            geo:
                null == geo
                    ? _value.geo
                    : geo // ignore: cast_nullable_to_non_nullable
                        as GeoLocation,
            method:
                null == method
                    ? _value.method
                    : method // ignore: cast_nullable_to_non_nullable
                        as String,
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
          )
          as $Val,
    );
  }

  /// Create a copy of TimeClockModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GeoLocationCopyWith<$Res> get geo {
    return $GeoLocationCopyWith<$Res>(_value.geo, (value) {
      return _then(_value.copyWith(geo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TimeClockModelImplCopyWith<$Res>
    implements $TimeClockModelCopyWith<$Res> {
  factory _$$TimeClockModelImplCopyWith(
    _$TimeClockModelImpl value,
    $Res Function(_$TimeClockModelImpl) then,
  ) = __$$TimeClockModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String staffId,
    String? shiftId,
    String type,
    @TimestampConverter() DateTime timestamp,
    String worksiteId,
    GeoLocation geo,
    String method,
    String? notes,
    @TimestampConverter() DateTime? createdAt,
  });

  @override
  $GeoLocationCopyWith<$Res> get geo;
}

/// @nodoc
class __$$TimeClockModelImplCopyWithImpl<$Res>
    extends _$TimeClockModelCopyWithImpl<$Res, _$TimeClockModelImpl>
    implements _$$TimeClockModelImplCopyWith<$Res> {
  __$$TimeClockModelImplCopyWithImpl(
    _$TimeClockModelImpl _value,
    $Res Function(_$TimeClockModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TimeClockModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? staffId = null,
    Object? shiftId = freezed,
    Object? type = null,
    Object? timestamp = null,
    Object? worksiteId = null,
    Object? geo = null,
    Object? method = null,
    Object? notes = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$TimeClockModelImpl(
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
        shiftId:
            freezed == shiftId
                ? _value.shiftId
                : shiftId // ignore: cast_nullable_to_non_nullable
                    as String?,
        type:
            null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                    as String,
        timestamp:
            null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                    as DateTime,
        worksiteId:
            null == worksiteId
                ? _value.worksiteId
                : worksiteId // ignore: cast_nullable_to_non_nullable
                    as String,
        geo:
            null == geo
                ? _value.geo
                : geo // ignore: cast_nullable_to_non_nullable
                    as GeoLocation,
        method:
            null == method
                ? _value.method
                : method // ignore: cast_nullable_to_non_nullable
                    as String,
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TimeClockModelImpl implements _TimeClockModel {
  const _$TimeClockModelImpl({
    required this.id,
    required this.staffId,
    this.shiftId,
    required this.type,
    @TimestampConverter() required this.timestamp,
    required this.worksiteId,
    required this.geo,
    required this.method,
    this.notes,
    @TimestampConverter() this.createdAt,
  });

  factory _$TimeClockModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TimeClockModelImplFromJson(json);

  @override
  final String id;
  @override
  final String staffId;
  @override
  final String? shiftId;
  @override
  final String type;
  // 'in' or 'out'
  @override
  @TimestampConverter()
  final DateTime timestamp;
  @override
  final String worksiteId;
  @override
  final GeoLocation geo;
  @override
  final String method;
  // 'mobile', 'web', 'manual'
  @override
  final String? notes;
  @override
  @TimestampConverter()
  final DateTime? createdAt;

  @override
  String toString() {
    return 'TimeClockModel(id: $id, staffId: $staffId, shiftId: $shiftId, type: $type, timestamp: $timestamp, worksiteId: $worksiteId, geo: $geo, method: $method, notes: $notes, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimeClockModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.staffId, staffId) || other.staffId == staffId) &&
            (identical(other.shiftId, shiftId) || other.shiftId == shiftId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.worksiteId, worksiteId) ||
                other.worksiteId == worksiteId) &&
            (identical(other.geo, geo) || other.geo == geo) &&
            (identical(other.method, method) || other.method == method) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    staffId,
    shiftId,
    type,
    timestamp,
    worksiteId,
    geo,
    method,
    notes,
    createdAt,
  );

  /// Create a copy of TimeClockModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimeClockModelImplCopyWith<_$TimeClockModelImpl> get copyWith =>
      __$$TimeClockModelImplCopyWithImpl<_$TimeClockModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TimeClockModelImplToJson(this);
  }
}

abstract class _TimeClockModel implements TimeClockModel {
  const factory _TimeClockModel({
    required final String id,
    required final String staffId,
    final String? shiftId,
    required final String type,
    @TimestampConverter() required final DateTime timestamp,
    required final String worksiteId,
    required final GeoLocation geo,
    required final String method,
    final String? notes,
    @TimestampConverter() final DateTime? createdAt,
  }) = _$TimeClockModelImpl;

  factory _TimeClockModel.fromJson(Map<String, dynamic> json) =
      _$TimeClockModelImpl.fromJson;

  @override
  String get id;
  @override
  String get staffId;
  @override
  String? get shiftId;
  @override
  String get type; // 'in' or 'out'
  @override
  @TimestampConverter()
  DateTime get timestamp;
  @override
  String get worksiteId;
  @override
  GeoLocation get geo;
  @override
  String get method; // 'mobile', 'web', 'manual'
  @override
  String? get notes;
  @override
  @TimestampConverter()
  DateTime? get createdAt;

  /// Create a copy of TimeClockModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimeClockModelImplCopyWith<_$TimeClockModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GeoLocation _$GeoLocationFromJson(Map<String, dynamic> json) {
  return _GeoLocation.fromJson(json);
}

/// @nodoc
mixin _$GeoLocation {
  double get lat => throw _privateConstructorUsedError;
  double get lng => throw _privateConstructorUsedError;
  double get accuracy => throw _privateConstructorUsedError;

  /// Serializes this GeoLocation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GeoLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GeoLocationCopyWith<GeoLocation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GeoLocationCopyWith<$Res> {
  factory $GeoLocationCopyWith(
    GeoLocation value,
    $Res Function(GeoLocation) then,
  ) = _$GeoLocationCopyWithImpl<$Res, GeoLocation>;
  @useResult
  $Res call({double lat, double lng, double accuracy});
}

/// @nodoc
class _$GeoLocationCopyWithImpl<$Res, $Val extends GeoLocation>
    implements $GeoLocationCopyWith<$Res> {
  _$GeoLocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GeoLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lat = null, Object? lng = null, Object? accuracy = null}) {
    return _then(
      _value.copyWith(
            lat:
                null == lat
                    ? _value.lat
                    : lat // ignore: cast_nullable_to_non_nullable
                        as double,
            lng:
                null == lng
                    ? _value.lng
                    : lng // ignore: cast_nullable_to_non_nullable
                        as double,
            accuracy:
                null == accuracy
                    ? _value.accuracy
                    : accuracy // ignore: cast_nullable_to_non_nullable
                        as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GeoLocationImplCopyWith<$Res>
    implements $GeoLocationCopyWith<$Res> {
  factory _$$GeoLocationImplCopyWith(
    _$GeoLocationImpl value,
    $Res Function(_$GeoLocationImpl) then,
  ) = __$$GeoLocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double lat, double lng, double accuracy});
}

/// @nodoc
class __$$GeoLocationImplCopyWithImpl<$Res>
    extends _$GeoLocationCopyWithImpl<$Res, _$GeoLocationImpl>
    implements _$$GeoLocationImplCopyWith<$Res> {
  __$$GeoLocationImplCopyWithImpl(
    _$GeoLocationImpl _value,
    $Res Function(_$GeoLocationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GeoLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lat = null, Object? lng = null, Object? accuracy = null}) {
    return _then(
      _$GeoLocationImpl(
        lat:
            null == lat
                ? _value.lat
                : lat // ignore: cast_nullable_to_non_nullable
                    as double,
        lng:
            null == lng
                ? _value.lng
                : lng // ignore: cast_nullable_to_non_nullable
                    as double,
        accuracy:
            null == accuracy
                ? _value.accuracy
                : accuracy // ignore: cast_nullable_to_non_nullable
                    as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GeoLocationImpl implements _GeoLocation {
  const _$GeoLocationImpl({
    required this.lat,
    required this.lng,
    required this.accuracy,
  });

  factory _$GeoLocationImpl.fromJson(Map<String, dynamic> json) =>
      _$$GeoLocationImplFromJson(json);

  @override
  final double lat;
  @override
  final double lng;
  @override
  final double accuracy;

  @override
  String toString() {
    return 'GeoLocation(lat: $lat, lng: $lng, accuracy: $accuracy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GeoLocationImpl &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng) &&
            (identical(other.accuracy, accuracy) ||
                other.accuracy == accuracy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, lat, lng, accuracy);

  /// Create a copy of GeoLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GeoLocationImplCopyWith<_$GeoLocationImpl> get copyWith =>
      __$$GeoLocationImplCopyWithImpl<_$GeoLocationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GeoLocationImplToJson(this);
  }
}

abstract class _GeoLocation implements GeoLocation {
  const factory _GeoLocation({
    required final double lat,
    required final double lng,
    required final double accuracy,
  }) = _$GeoLocationImpl;

  factory _GeoLocation.fromJson(Map<String, dynamic> json) =
      _$GeoLocationImpl.fromJson;

  @override
  double get lat;
  @override
  double get lng;
  @override
  double get accuracy;

  /// Create a copy of GeoLocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GeoLocationImplCopyWith<_$GeoLocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
