// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clock_record_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ClockRecordModelImpl _$$ClockRecordModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ClockRecordModelImpl(
      id: json['id'] as String,
      staffId: json['staffId'] as String,
      businessId: json['businessId'] as String,
      date: DateTime.parse(json['date'] as String),
      entries: (json['entries'] as List<dynamic>)
          .map((e) => ClockEntryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      currentStatus: json['currentStatus'] == null
          ? null
          : ClockStatusModel.fromJson(
              json['currentStatus'] as Map<String, dynamic>),
      createdAt: const TimestampConverter().fromJson(json['createdAt']),
      updatedAt: const TimestampConverter().fromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$ClockRecordModelImplToJson(
        _$ClockRecordModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'staffId': instance.staffId,
      'businessId': instance.businessId,
      'date': instance.date.toIso8601String(),
      'entries': instance.entries,
      'currentStatus': instance.currentStatus,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
      'updatedAt': const TimestampConverter().toJson(instance.updatedAt),
    };

_$ClockEntryModelImpl _$$ClockEntryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ClockEntryModelImpl(
      id: json['id'] as String,
      action: $enumDecode(_$ClockActionTypeEnumMap, json['action']),
      timestamp: DateTime.parse(json['timestamp'] as String),
      location:
          LocationModel.fromJson(json['location'] as Map<String, dynamic>),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$ClockEntryModelImplToJson(
        _$ClockEntryModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'action': _$ClockActionTypeEnumMap[instance.action]!,
      'timestamp': instance.timestamp.toIso8601String(),
      'location': instance.location,
      'notes': instance.notes,
    };

const _$ClockActionTypeEnumMap = {
  ClockActionType.startShift: 'start_shift',
  ClockActionType.endShift: 'end_shift',
  ClockActionType.startBreak: 'start_break',
  ClockActionType.endBreak: 'end_break',
};

_$ClockStatusModelImpl _$$ClockStatusModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ClockStatusModelImpl(
      isOnShift: json['isOnShift'] as bool,
      isOnBreak: json['isOnBreak'] as bool,
      shiftStartTime:
          const TimestampConverter().fromJson(json['shiftStartTime']),
      breakStartTime:
          const TimestampConverter().fromJson(json['breakStartTime']),
      lastActionTime:
          const TimestampConverter().fromJson(json['lastActionTime']),
      lastAction:
          $enumDecodeNullable(_$ClockActionTypeEnumMap, json['lastAction']),
    );

Map<String, dynamic> _$$ClockStatusModelImplToJson(
        _$ClockStatusModelImpl instance) =>
    <String, dynamic>{
      'isOnShift': instance.isOnShift,
      'isOnBreak': instance.isOnBreak,
      'shiftStartTime':
          const TimestampConverter().toJson(instance.shiftStartTime),
      'breakStartTime':
          const TimestampConverter().toJson(instance.breakStartTime),
      'lastActionTime':
          const TimestampConverter().toJson(instance.lastActionTime),
      'lastAction': _$ClockActionTypeEnumMap[instance.lastAction],
    };

_$LocationModelImpl _$$LocationModelImplFromJson(Map<String, dynamic> json) =>
    _$LocationModelImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      address: json['address'] as String,
      isWithinRange: json['isWithinRange'] as bool,
      distanceFromBusiness: (json['distanceFromBusiness'] as num).toDouble(),
    );

Map<String, dynamic> _$$LocationModelImplToJson(_$LocationModelImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'address': instance.address,
      'isWithinRange': instance.isWithinRange,
      'distanceFromBusiness': instance.distanceFromBusiness,
    };
