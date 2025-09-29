import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'weekly_rota_model.freezed.dart';
part 'weekly_rota_model.g.dart';

@freezed
class WeeklyRotaModel with _$WeeklyRotaModel {
  const factory WeeklyRotaModel({
    required String id,
    required String businessId,
    required int month,
    required int year,
    required String week,
    required List<StaffRotaModel> staffRotas,
    @TimestampConverter() required DateTime publishedAt,
    required String publishedBy,
    @TimestampConverter() required DateTime createdAt,
    @TimestampConverter() required DateTime updatedAt,
  }) = _WeeklyRotaModel;

  factory WeeklyRotaModel.fromJson(Map<String, dynamic> json) =>
      _$WeeklyRotaModelFromJson(json);
}

@freezed
class StaffRotaModel with _$StaffRotaModel {
  const factory StaffRotaModel({
    required String staffId,
    required String startDate,
    required List<DayScheduleModel> schedules,
  }) = _StaffRotaModel;

  factory StaffRotaModel.fromJson(Map<String, dynamic> json) =>
      _$StaffRotaModelFromJson(json);
}

@freezed
class DayScheduleModel with _$DayScheduleModel {
  const factory DayScheduleModel({
    required String day,
    required String startTime,
    required String endTime,
    required bool isWorking,
  }) = _DayScheduleModel;

  factory DayScheduleModel.fromJson(Map<String, dynamic> json) =>
      _$DayScheduleModelFromJson(json);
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

// Helper class to represent individual shifts for easier display
@freezed
class IndividualShiftModel with _$IndividualShiftModel {
  const factory IndividualShiftModel({
    required String staffId,
    required DateTime start,
    required DateTime end,
    required String status,
    String? locationName,
    String? notes,
  }) = _IndividualShiftModel;
}
