import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'holiday_request_model.freezed.dart';
part 'holiday_request_model.g.dart';

@freezed
class HolidayRequestModel with _$HolidayRequestModel {
  const factory HolidayRequestModel({
    required String id,
    required String staffId,
    required String staffName,
    @TimestampConverter() required DateTime startDate,
    @TimestampConverter() required DateTime endDate,
    required String reason,
    required String status, // pending, approved, rejected
    String? managerNotes,
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? updatedAt,
  }) = _HolidayRequestModel;

  factory HolidayRequestModel.fromJson(Map<String, dynamic> json) =>
      _$HolidayRequestModelFromJson(json);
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
