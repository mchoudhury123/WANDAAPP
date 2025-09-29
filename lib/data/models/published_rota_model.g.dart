// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'published_rota_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PublishedRotaModelImpl _$$PublishedRotaModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PublishedRotaModelImpl(
      id: json['id'] as String,
      staffId: json['staffId'] as String,
      locationId: json['locationId'] as String,
      start: DateTime.parse(json['start'] as String),
      end: DateTime.parse(json['end'] as String),
      status: json['status'] as String,
      notes: json['notes'] as String?,
      locationName: json['locationName'] as String?,
      staffName: json['staffName'] as String?,
      createdAt:
          const TimestampConverter().fromJson(json['createdAt'] as Timestamp?),
      updatedAt:
          const TimestampConverter().fromJson(json['updatedAt'] as Timestamp?),
    );

Map<String, dynamic> _$$PublishedRotaModelImplToJson(
        _$PublishedRotaModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'staffId': instance.staffId,
      'locationId': instance.locationId,
      'start': instance.start.toIso8601String(),
      'end': instance.end.toIso8601String(),
      'status': instance.status,
      'notes': instance.notes,
      'locationName': instance.locationName,
      'staffName': instance.staffName,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
      'updatedAt': const TimestampConverter().toJson(instance.updatedAt),
    };
