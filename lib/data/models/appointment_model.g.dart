// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppointmentModelImpl _$$AppointmentModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AppointmentModelImpl(
      id: json['id'] as String,
      clientName: json['clientName'] as String?,
      clientPhone: json['clientPhone'] as String?,
      clientEmail: json['clientEmail'] as String?,
      service: json['service'] as String?,
      services: (json['services'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      appointmentDate:
          const TimestampConverter().fromJson(json['appointmentDate']),
      startTime: const TimestampConverter().fromJson(json['startTime']),
      endTime: const TimestampConverter().fromJson(json['endTime']),
      staffId: json['staffId'] as String?,
      staffName: json['staffName'] as String?,
      businessId: json['businessId'] as String?,
      status: $enumDecodeNullable(_$AppointmentStatusEnumMap, json['status']) ??
          AppointmentStatus.pending,
      station: json['station'] as String?,
      notes: json['notes'] as String?,
      totalPrice: (json['totalPrice'] as num?)?.toDouble(),
      currency: json['currency'] as String? ?? 'QAR',
      isWalkIn: json['isWalkIn'] as bool? ?? false,
      source: json['source'] as String?,
      createdAt: const TimestampConverter().fromJson(json['createdAt']),
      updatedAt: const TimestampConverter().fromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$AppointmentModelImplToJson(
        _$AppointmentModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'clientName': instance.clientName,
      'clientPhone': instance.clientPhone,
      'clientEmail': instance.clientEmail,
      'service': instance.service,
      'services': instance.services,
      'appointmentDate':
          const TimestampConverter().toJson(instance.appointmentDate),
      'startTime': const TimestampConverter().toJson(instance.startTime),
      'endTime': const TimestampConverter().toJson(instance.endTime),
      'staffId': instance.staffId,
      'staffName': instance.staffName,
      'businessId': instance.businessId,
      'status': _$AppointmentStatusEnumMap[instance.status]!,
      'station': instance.station,
      'notes': instance.notes,
      'totalPrice': instance.totalPrice,
      'currency': instance.currency,
      'isWalkIn': instance.isWalkIn,
      'source': instance.source,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
      'updatedAt': const TimestampConverter().toJson(instance.updatedAt),
    };

const _$AppointmentStatusEnumMap = {
  AppointmentStatus.pending: 'pending',
  AppointmentStatus.confirmed: 'confirmed',
  AppointmentStatus.inProgress: 'in_progress',
  AppointmentStatus.completed: 'completed',
  AppointmentStatus.cancelled: 'cancelled',
  AppointmentStatus.noShow: 'no_show',
};
