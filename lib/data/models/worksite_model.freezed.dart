// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'worksite_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WorksiteModel _$WorksiteModelFromJson(Map<String, dynamic> json) {
  return _WorksiteModel.fromJson(json);
}

/// @nodoc
mixin _$WorksiteModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  GeoLocation get geo => throw _privateConstructorUsedError;
  double get radiusMeters => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  bool? get active => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this WorksiteModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorksiteModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorksiteModelCopyWith<WorksiteModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorksiteModelCopyWith<$Res> {
  factory $WorksiteModelCopyWith(
    WorksiteModel value,
    $Res Function(WorksiteModel) then,
  ) = _$WorksiteModelCopyWithImpl<$Res, WorksiteModel>;
  @useResult
  $Res call({
    String id,
    String name,
    GeoLocation geo,
    double radiusMeters,
    String? address,
    String? description,
    bool? active,
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? updatedAt,
  });

  $GeoLocationCopyWith<$Res> get geo;
}

/// @nodoc
class _$WorksiteModelCopyWithImpl<$Res, $Val extends WorksiteModel>
    implements $WorksiteModelCopyWith<$Res> {
  _$WorksiteModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorksiteModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? geo = null,
    Object? radiusMeters = null,
    Object? address = freezed,
    Object? description = freezed,
    Object? active = freezed,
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
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            geo:
                null == geo
                    ? _value.geo
                    : geo // ignore: cast_nullable_to_non_nullable
                        as GeoLocation,
            radiusMeters:
                null == radiusMeters
                    ? _value.radiusMeters
                    : radiusMeters // ignore: cast_nullable_to_non_nullable
                        as double,
            address:
                freezed == address
                    ? _value.address
                    : address // ignore: cast_nullable_to_non_nullable
                        as String?,
            description:
                freezed == description
                    ? _value.description
                    : description // ignore: cast_nullable_to_non_nullable
                        as String?,
            active:
                freezed == active
                    ? _value.active
                    : active // ignore: cast_nullable_to_non_nullable
                        as bool?,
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

  /// Create a copy of WorksiteModel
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
abstract class _$$WorksiteModelImplCopyWith<$Res>
    implements $WorksiteModelCopyWith<$Res> {
  factory _$$WorksiteModelImplCopyWith(
    _$WorksiteModelImpl value,
    $Res Function(_$WorksiteModelImpl) then,
  ) = __$$WorksiteModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    GeoLocation geo,
    double radiusMeters,
    String? address,
    String? description,
    bool? active,
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? updatedAt,
  });

  @override
  $GeoLocationCopyWith<$Res> get geo;
}

/// @nodoc
class __$$WorksiteModelImplCopyWithImpl<$Res>
    extends _$WorksiteModelCopyWithImpl<$Res, _$WorksiteModelImpl>
    implements _$$WorksiteModelImplCopyWith<$Res> {
  __$$WorksiteModelImplCopyWithImpl(
    _$WorksiteModelImpl _value,
    $Res Function(_$WorksiteModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorksiteModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? geo = null,
    Object? radiusMeters = null,
    Object? address = freezed,
    Object? description = freezed,
    Object? active = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$WorksiteModelImpl(
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as String,
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        geo:
            null == geo
                ? _value.geo
                : geo // ignore: cast_nullable_to_non_nullable
                    as GeoLocation,
        radiusMeters:
            null == radiusMeters
                ? _value.radiusMeters
                : radiusMeters // ignore: cast_nullable_to_non_nullable
                    as double,
        address:
            freezed == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                    as String?,
        description:
            freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                    as String?,
        active:
            freezed == active
                ? _value.active
                : active // ignore: cast_nullable_to_non_nullable
                    as bool?,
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
class _$WorksiteModelImpl implements _WorksiteModel {
  const _$WorksiteModelImpl({
    required this.id,
    required this.name,
    required this.geo,
    required this.radiusMeters,
    this.address,
    this.description,
    this.active,
    @TimestampConverter() this.createdAt,
    @TimestampConverter() this.updatedAt,
  });

  factory _$WorksiteModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorksiteModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final GeoLocation geo;
  @override
  final double radiusMeters;
  @override
  final String? address;
  @override
  final String? description;
  @override
  final bool? active;
  @override
  @TimestampConverter()
  final DateTime? createdAt;
  @override
  @TimestampConverter()
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'WorksiteModel(id: $id, name: $name, geo: $geo, radiusMeters: $radiusMeters, address: $address, description: $description, active: $active, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorksiteModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.geo, geo) || other.geo == geo) &&
            (identical(other.radiusMeters, radiusMeters) ||
                other.radiusMeters == radiusMeters) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.active, active) || other.active == active) &&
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
    name,
    geo,
    radiusMeters,
    address,
    description,
    active,
    createdAt,
    updatedAt,
  );

  /// Create a copy of WorksiteModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorksiteModelImplCopyWith<_$WorksiteModelImpl> get copyWith =>
      __$$WorksiteModelImplCopyWithImpl<_$WorksiteModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorksiteModelImplToJson(this);
  }
}

abstract class _WorksiteModel implements WorksiteModel {
  const factory _WorksiteModel({
    required final String id,
    required final String name,
    required final GeoLocation geo,
    required final double radiusMeters,
    final String? address,
    final String? description,
    final bool? active,
    @TimestampConverter() final DateTime? createdAt,
    @TimestampConverter() final DateTime? updatedAt,
  }) = _$WorksiteModelImpl;

  factory _WorksiteModel.fromJson(Map<String, dynamic> json) =
      _$WorksiteModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  GeoLocation get geo;
  @override
  double get radiusMeters;
  @override
  String? get address;
  @override
  String? get description;
  @override
  bool? get active;
  @override
  @TimestampConverter()
  DateTime? get createdAt;
  @override
  @TimestampConverter()
  DateTime? get updatedAt;

  /// Create a copy of WorksiteModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorksiteModelImplCopyWith<_$WorksiteModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
