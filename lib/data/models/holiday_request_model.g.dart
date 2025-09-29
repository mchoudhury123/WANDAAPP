// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'holiday_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HolidayRequestModelImpl _$$HolidayRequestModelImplFromJson(
        Map<String, dynamic> json) =>
    _$HolidayRequestModelImpl(
      id: json['id'] as String,
      staffId: json['staffId'] as String,
      staffName: json['staffName'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      reason: json['reason'] as String,
      status: json['status'] as String,
      managerNotes: json['managerNotes'] as String?,
      createdAt:
          const TimestampConverter().fromJson(json['createdAt'] as Timestamp?),
      updatedAt:
          const TimestampConverter().fromJson(json['updatedAt'] as Timestamp?),
    );

Map<String, dynamic> _$$HolidayRequestModelImplToJson(
        _$HolidayRequestModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'staffId': instance.staffId,
      'staffName': instance.staffName,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'reason': instance.reason,
      'status': instance.status,
      'managerNotes': instance.managerNotes,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
      'updatedAt': const TimestampConverter().toJson(instance.updatedAt),
    };
