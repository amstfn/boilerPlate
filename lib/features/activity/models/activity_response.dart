/// Activity response models
import 'package:json_annotation/json_annotation.dart';

part 'activity_response.g.dart';

@JsonSerializable()
class ActivityResponse {
  final String? id;
  final String? hostId;
  final String? title;
  final String? description;
  final DateTime? startTime;
  final DateTime? endTime;
  final bool? isOnline;
  final String? province;
  final String? city;
  final String? place;
  final double? lat;
  final double? long;
  final double? cost;
  final int? costType;
  final int? participants;
  final int? minAge;
  final int? maxAge;
  final String? genderRestriction;
  final int? privacy;
  final List<String>? tags;

  ActivityResponse({
    this.id,
    this.hostId,
    this.title,
    this.description,
    this.startTime,
    this.endTime,
    this.isOnline,
    this.province,
    this.city,
    this.place,
    this.lat,
    this.long,
    this.cost,
    this.costType,
    this.participants,
    this.minAge,
    this.maxAge,
    this.genderRestriction,
    this.privacy,
    this.tags,
  });

  factory ActivityResponse.fromJson(Map<String, dynamic> json) =>
      _$ActivityResponseFromJson(json);
  Map<String, dynamic> toJson() => _$ActivityResponseToJson(this);
}
