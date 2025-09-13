// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'worksite_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorksiteModelImpl _$$WorksiteModelImplFromJson(Map<String, dynamic> json) =>
    _$WorksiteModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      geo: GeoLocation.fromJson(json['geo'] as Map<String, dynamic>),
      radiusMeters: (json['radiusMeters'] as num).toDouble(),
      address: json['address'] as String?,
      description: json['description'] as String?,
      active: json['active'] as bool?,
      createdAt: const TimestampConverter().fromJson(
        json['createdAt'] as Timestamp?,
      ),
      updatedAt: const TimestampConverter().fromJson(
        json['updatedAt'] as Timestamp?,
      ),
    );

Map<String, dynamic> _$$WorksiteModelImplToJson(_$WorksiteModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'geo': instance.geo,
      'radiusMeters': instance.radiusMeters,
      'address': instance.address,
      'description': instance.description,
      'active': instance.active,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
      'updatedAt': const TimestampConverter().toJson(instance.updatedAt),
    };
