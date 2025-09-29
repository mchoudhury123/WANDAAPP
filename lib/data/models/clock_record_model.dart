import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'clock_record_model.freezed.dart';
part 'clock_record_model.g.dart';

@freezed
class ClockRecordModel with _$ClockRecordModel {
  const factory ClockRecordModel({
    required String id,
    required String staffId,
    required String businessId,
    required DateTime date, // Date of the work day (YYYY-MM-DD)
    required List<ClockEntryModel> entries,
    ClockStatusModel? currentStatus,
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? updatedAt,
  }) = _ClockRecordModel;

  factory ClockRecordModel.fromJson(Map<String, dynamic> json) =>
      _$ClockRecordModelFromJson(json);
}

@freezed
class ClockEntryModel with _$ClockEntryModel {
  const factory ClockEntryModel({
    required String id,
    required ClockActionType action,
    @TimestampConverter() required DateTime timestamp,
    required LocationModel location,
    String? notes,
  }) = _ClockEntryModel;

  factory ClockEntryModel.fromJson(Map<String, dynamic> json) =>
      _$ClockEntryModelFromJson(json);
}

@freezed
class ClockStatusModel with _$ClockStatusModel {
  const factory ClockStatusModel({
    required bool isOnShift,
    required bool isOnBreak,
    @TimestampConverter() DateTime? shiftStartTime,
    @TimestampConverter() DateTime? breakStartTime,
    @TimestampConverter() DateTime? lastActionTime,
    ClockActionType? lastAction,
  }) = _ClockStatusModel;

  factory ClockStatusModel.fromJson(Map<String, dynamic> json) =>
      _$ClockStatusModelFromJson(json);
}

@freezed
class LocationModel with _$LocationModel {
  const factory LocationModel({
    required double latitude,
    required double longitude,
    required String address,
    required bool isWithinRange,
    required double distanceFromBusiness, // in meters
  }) = _LocationModel;

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);
}

enum ClockActionType {
  @JsonValue('start_shift')
  startShift,
  @JsonValue('end_shift')
  endShift,
  @JsonValue('start_break')
  startBreak,
  @JsonValue('end_break')
  endBreak,
}

class TimestampConverter implements JsonConverter<DateTime?, dynamic> {
  const TimestampConverter();

  @override
  DateTime? fromJson(dynamic value) {
    if (value == null) return null;
    if (value is Timestamp) return value.toDate();
    if (value is String) return DateTime.parse(value);
    throw ArgumentError('Cannot convert $value to DateTime');
  }

  @override
  dynamic toJson(DateTime? dateTime) {
    return dateTime?.toIso8601String();
  }
}
