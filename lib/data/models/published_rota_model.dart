import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'published_rota_model.freezed.dart';
part 'published_rota_model.g.dart';

@freezed
class PublishedRotaModel with _$PublishedRotaModel {
  const factory PublishedRotaModel({
    required String id,
    required String staffId,
    required String locationId,
    @TimestampConverter() required DateTime start,
    @TimestampConverter() required DateTime end,
    required String status, // scheduled, confirmed, completed, cancelled
    String? notes,
    String? locationName, // For easier display
    String? staffName, // For easier display
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? updatedAt,
  }) = _PublishedRotaModel;

  factory PublishedRotaModel.fromJson(Map<String, dynamic> json) =>
      _$PublishedRotaModelFromJson(json);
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
