// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timeclock_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TimeClockModelImpl _$$TimeClockModelImplFromJson(Map<String, dynamic> json) =>
    _$TimeClockModelImpl(
      id: json['id'] as String,
      staffId: json['staffId'] as String,
      shiftId: json['shiftId'] as String?,
      type: json['type'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      worksiteId: json['worksiteId'] as String,
      geo: GeoLocation.fromJson(json['geo'] as Map<String, dynamic>),
      method: json['method'] as String,
      notes: json['notes'] as String?,
      createdAt:
          const TimestampConverter().fromJson(json['createdAt'] as Timestamp?),
    );

Map<String, dynamic> _$$TimeClockModelImplToJson(
        _$TimeClockModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'staffId': instance.staffId,
      'shiftId': instance.shiftId,
      'type': instance.type,
      'timestamp': instance.timestamp.toIso8601String(),
      'worksiteId': instance.worksiteId,
      'geo': instance.geo,
      'method': instance.method,
      'notes': instance.notes,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
    };

_$GeoLocationImpl _$$GeoLocationImplFromJson(Map<String, dynamic> json) =>
    _$GeoLocationImpl(
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      accuracy: (json['accuracy'] as num).toDouble(),
    );

Map<String, dynamic> _$$GeoLocationImplToJson(_$GeoLocationImpl instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'lng': instance.lng,
      'accuracy': instance.accuracy,
    };
