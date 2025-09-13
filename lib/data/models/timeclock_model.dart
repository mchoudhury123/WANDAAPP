import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'timeclock_model.freezed.dart';
part 'timeclock_model.g.dart';

@freezed
class TimeClockModel with _$TimeClockModel {
  const factory TimeClockModel({
    required String id,
    required String staffId,
    String? shiftId,
    required String type, // 'in' or 'out'
    @TimestampConverter() required DateTime timestamp,
    required String worksiteId,
    required GeoLocation geo,
    required String method, // 'mobile', 'web', 'manual'
    String? notes,
    @TimestampConverter() DateTime? createdAt,
  }) = _TimeClockModel;

  factory TimeClockModel.fromJson(Map<String, dynamic> json) =>
      _$TimeClockModelFromJson(json);
}

@freezed
class GeoLocation with _$GeoLocation {
  const factory GeoLocation({
    required double lat,
    required double lng,
    required double accuracy,
  }) = _GeoLocation;

  factory GeoLocation.fromJson(Map<String, dynamic> json) =>
      _$GeoLocationFromJson(json);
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
