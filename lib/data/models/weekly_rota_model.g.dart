// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weekly_rota_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WeeklyRotaModelImpl _$$WeeklyRotaModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WeeklyRotaModelImpl(
      id: json['id'] as String,
      businessId: json['businessId'] as String,
      month: (json['month'] as num).toInt(),
      year: (json['year'] as num).toInt(),
      week: json['week'] as String,
      staffRotas: (json['staffRotas'] as List<dynamic>)
          .map((e) => StaffRotaModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      publishedAt: DateTime.parse(json['publishedAt'] as String),
      publishedBy: json['publishedBy'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$WeeklyRotaModelImplToJson(
        _$WeeklyRotaModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'businessId': instance.businessId,
      'month': instance.month,
      'year': instance.year,
      'week': instance.week,
      'staffRotas': instance.staffRotas,
      'publishedAt': instance.publishedAt.toIso8601String(),
      'publishedBy': instance.publishedBy,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

_$StaffRotaModelImpl _$$StaffRotaModelImplFromJson(Map<String, dynamic> json) =>
    _$StaffRotaModelImpl(
      staffId: json['staffId'] as String,
      startDate: json['startDate'] as String,
      schedules: (json['schedules'] as List<dynamic>)
          .map((e) => DayScheduleModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$StaffRotaModelImplToJson(
        _$StaffRotaModelImpl instance) =>
    <String, dynamic>{
      'staffId': instance.staffId,
      'startDate': instance.startDate,
      'schedules': instance.schedules,
    };

_$DayScheduleModelImpl _$$DayScheduleModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DayScheduleModelImpl(
      day: json['day'] as String,
      startTime: json['startTime'] as String,
      endTime: json['endTime'] as String,
      isWorking: json['isWorking'] as bool,
    );

Map<String, dynamic> _$$DayScheduleModelImplToJson(
        _$DayScheduleModelImpl instance) =>
    <String, dynamic>{
      'day': instance.day,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'isWorking': instance.isWorking,
    };
