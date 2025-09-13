// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PayrollModelImpl _$$PayrollModelImplFromJson(Map<String, dynamic> json) =>
    _$PayrollModelImpl(
      id: json['id'] as String,
      staffId: json['staffId'] as String,
      periodStart: DateTime.parse(json['periodStart'] as String),
      periodEnd: DateTime.parse(json['periodEnd'] as String),
      gross: (json['gross'] as num).toDouble(),
      net: (json['net'] as num).toDouble(),
      commission: (json['commission'] as num).toDouble(),
      tips: (json['tips'] as num).toDouble(),
      deductions: (json['deductions'] as num).toDouble(),
      currency: json['currency'] as String,
      payslipUrl: json['payslipUrl'] as String?,
      status: json['status'] as String?,
      notes: json['notes'] as String?,
      createdAt: const TimestampConverter().fromJson(
        json['createdAt'] as Timestamp?,
      ),
      updatedAt: const TimestampConverter().fromJson(
        json['updatedAt'] as Timestamp?,
      ),
    );

Map<String, dynamic> _$$PayrollModelImplToJson(_$PayrollModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'staffId': instance.staffId,
      'periodStart': instance.periodStart.toIso8601String(),
      'periodEnd': instance.periodEnd.toIso8601String(),
      'gross': instance.gross,
      'net': instance.net,
      'commission': instance.commission,
      'tips': instance.tips,
      'deductions': instance.deductions,
      'currency': instance.currency,
      'payslipUrl': instance.payslipUrl,
      'status': instance.status,
      'notes': instance.notes,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
      'updatedAt': const TimestampConverter().toJson(instance.updatedAt),
    };
