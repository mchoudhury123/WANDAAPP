import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'timeclock_model.dart';

part 'worksite_model.freezed.dart';
part 'worksite_model.g.dart';

@freezed
class WorksiteModel with _$WorksiteModel {
  const factory WorksiteModel({
    required String id,
    required String name,
    required GeoLocation geo,
    required double radiusMeters,
    String? address,
    String? description,
    bool? active,
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? updatedAt,
  }) = _WorksiteModel;

  factory WorksiteModel.fromJson(Map<String, dynamic> json) =>
      _$WorksiteModelFromJson(json);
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
