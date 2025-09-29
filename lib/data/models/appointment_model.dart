import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'appointment_model.freezed.dart';
part 'appointment_model.g.dart';

@freezed
class AppointmentModel with _$AppointmentModel {
  const factory AppointmentModel({
    required String id,
    String? clientName, // Made nullable to handle missing data
    String? clientPhone,
    String? clientEmail,
    String? service, // Made nullable to handle missing data
    @Default([]) List<String> services, // Default to empty list
    @TimestampConverter() DateTime? appointmentDate, // Made nullable
    @TimestampConverter() DateTime? startTime, // Made nullable
    @TimestampConverter() DateTime? endTime, // Made nullable
    String? staffId, // Made nullable
    String? staffName,
    String? businessId,
    @Default(AppointmentStatus.pending) AppointmentStatus status, // Default status
    String? station,
    String? notes,
    double? totalPrice,
    @Default('QAR') String currency, // Default currency
    @Default(false) bool isWalkIn, // Default to false
    String? source, // online, phone, walk-in
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? updatedAt,
  }) = _AppointmentModel;

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      _$AppointmentModelFromJson(json);
}

enum AppointmentStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('confirmed')
  confirmed,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('completed')
  completed,
  @JsonValue('cancelled')
  cancelled,
  @JsonValue('no_show')
  noShow,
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
