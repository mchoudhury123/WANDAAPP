// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'published_rota_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PublishedRotaModel _$PublishedRotaModelFromJson(Map<String, dynamic> json) {
  return _PublishedRotaModel.fromJson(json);
}

/// @nodoc
mixin _$PublishedRotaModel {
  String get id => throw _privateConstructorUsedError;
  String get staffId => throw _privateConstructorUsedError;
  String get locationId => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime get start => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime get end => throw _privateConstructorUsedError;
  String get status =>
      throw _privateConstructorUsedError; // scheduled, confirmed, completed, cancelled
  String? get notes => throw _privateConstructorUsedError;
  String? get locationName =>
      throw _privateConstructorUsedError; // For easier display
  String? get staffName =>
      throw _privateConstructorUsedError; // For easier display
  @TimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this PublishedRotaModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PublishedRotaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PublishedRotaModelCopyWith<PublishedRotaModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PublishedRotaModelCopyWith<$Res> {
  factory $PublishedRotaModelCopyWith(
          PublishedRotaModel value, $Res Function(PublishedRotaModel) then) =
      _$PublishedRotaModelCopyWithImpl<$Res, PublishedRotaModel>;
  @useResult
  $Res call(
      {String id,
      String staffId,
      String locationId,
      @TimestampConverter() DateTime start,
      @TimestampConverter() DateTime end,
      String status,
      String? notes,
      String? locationName,
      String? staffName,
      @TimestampConverter() DateTime? createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class _$PublishedRotaModelCopyWithImpl<$Res, $Val extends PublishedRotaModel>
    implements $PublishedRotaModelCopyWith<$Res> {
  _$PublishedRotaModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PublishedRotaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? staffId = null,
    Object? locationId = null,
    Object? start = null,
    Object? end = null,
    Object? status = null,
    Object? notes = freezed,
    Object? locationName = freezed,
    Object? staffName = freezed,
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
      locationId: null == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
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
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      staffName: freezed == staffName
          ? _value.staffName
          : staffName // ignore: cast_nullable_to_non_nullable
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
abstract class _$$PublishedRotaModelImplCopyWith<$Res>
    implements $PublishedRotaModelCopyWith<$Res> {
  factory _$$PublishedRotaModelImplCopyWith(_$PublishedRotaModelImpl value,
          $Res Function(_$PublishedRotaModelImpl) then) =
      __$$PublishedRotaModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String staffId,
      String locationId,
      @TimestampConverter() DateTime start,
      @TimestampConverter() DateTime end,
      String status,
      String? notes,
      String? locationName,
      String? staffName,
      @TimestampConverter() DateTime? createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class __$$PublishedRotaModelImplCopyWithImpl<$Res>
    extends _$PublishedRotaModelCopyWithImpl<$Res, _$PublishedRotaModelImpl>
    implements _$$PublishedRotaModelImplCopyWith<$Res> {
  __$$PublishedRotaModelImplCopyWithImpl(_$PublishedRotaModelImpl _value,
      $Res Function(_$PublishedRotaModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of PublishedRotaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? staffId = null,
    Object? locationId = null,
    Object? start = null,
    Object? end = null,
    Object? status = null,
    Object? notes = freezed,
    Object? locationName = freezed,
    Object? staffName = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$PublishedRotaModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      staffId: null == staffId
          ? _value.staffId
          : staffId // ignore: cast_nullable_to_non_nullable
              as String,
      locationId: null == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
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
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      staffName: freezed == staffName
          ? _value.staffName
          : staffName // ignore: cast_nullable_to_non_nullable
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
class _$PublishedRotaModelImpl implements _PublishedRotaModel {
  const _$PublishedRotaModelImpl(
      {required this.id,
      required this.staffId,
      required this.locationId,
      @TimestampConverter() required this.start,
      @TimestampConverter() required this.end,
      required this.status,
      this.notes,
      this.locationName,
      this.staffName,
      @TimestampConverter() this.createdAt,
      @TimestampConverter() this.updatedAt});

  factory _$PublishedRotaModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PublishedRotaModelImplFromJson(json);

  @override
  final String id;
  @override
  final String staffId;
  @override
  final String locationId;
  @override
  @TimestampConverter()
  final DateTime start;
  @override
  @TimestampConverter()
  final DateTime end;
  @override
  final String status;
// scheduled, confirmed, completed, cancelled
  @override
  final String? notes;
  @override
  final String? locationName;
// For easier display
  @override
  final String? staffName;
// For easier display
  @override
  @TimestampConverter()
  final DateTime? createdAt;
  @override
  @TimestampConverter()
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'PublishedRotaModel(id: $id, staffId: $staffId, locationId: $locationId, start: $start, end: $end, status: $status, notes: $notes, locationName: $locationName, staffName: $staffName, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PublishedRotaModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.staffId, staffId) || other.staffId == staffId) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.start, start) || other.start == start) &&
            (identical(other.end, end) || other.end == end) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.staffName, staffName) ||
                other.staffName == staffName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, staffId, locationId, start,
      end, status, notes, locationName, staffName, createdAt, updatedAt);

  /// Create a copy of PublishedRotaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PublishedRotaModelImplCopyWith<_$PublishedRotaModelImpl> get copyWith =>
      __$$PublishedRotaModelImplCopyWithImpl<_$PublishedRotaModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PublishedRotaModelImplToJson(
      this,
    );
  }
}

abstract class _PublishedRotaModel implements PublishedRotaModel {
  const factory _PublishedRotaModel(
          {required final String id,
          required final String staffId,
          required final String locationId,
          @TimestampConverter() required final DateTime start,
          @TimestampConverter() required final DateTime end,
          required final String status,
          final String? notes,
          final String? locationName,
          final String? staffName,
          @TimestampConverter() final DateTime? createdAt,
          @TimestampConverter() final DateTime? updatedAt}) =
      _$PublishedRotaModelImpl;

  factory _PublishedRotaModel.fromJson(Map<String, dynamic> json) =
      _$PublishedRotaModelImpl.fromJson;

  @override
  String get id;
  @override
  String get staffId;
  @override
  String get locationId;
  @override
  @TimestampConverter()
  DateTime get start;
  @override
  @TimestampConverter()
  DateTime get end;
  @override
  String get status; // scheduled, confirmed, completed, cancelled
  @override
  String? get notes;
  @override
  String? get locationName; // For easier display
  @override
  String? get staffName; // For easier display
  @override
  @TimestampConverter()
  DateTime? get createdAt;
  @override
  @TimestampConverter()
  DateTime? get updatedAt;

  /// Create a copy of PublishedRotaModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PublishedRotaModelImplCopyWith<_$PublishedRotaModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
