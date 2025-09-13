import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'payroll_model.freezed.dart';
part 'payroll_model.g.dart';

@freezed
class PayrollModel with _$PayrollModel {
  const factory PayrollModel({
    required String id,
    required String staffId,
    @TimestampConverter() required DateTime periodStart,
    @TimestampConverter() required DateTime periodEnd,
    required double gross,
    required double net,
    required double commission,
    required double tips,
    required double deductions,
    required String currency, // 'QAR'
    String? payslipUrl,
    String? status, // 'pending', 'approved', 'paid'
    String? notes,
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? updatedAt,
  }) = _PayrollModel;

  factory PayrollModel.fromJson(Map<String, dynamic> json) =>
      _$PayrollModelFromJson(json);
}

class TimestampConverter implements JsonConverter<DateTime?, Timestamp?> {
  const TimestampConverter();

  @override
  DateTime? fromJson(Timestamp? timestamp) {
    return timestamp?.toDate();
  }

  @override
  Timestamp? toJson(DateTime? dateTime) {
    return dateTime != null ? Timestamp.fromDate(dateTime) : null;
  }
}
