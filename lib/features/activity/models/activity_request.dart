/// Activity request models
import 'package:json_annotation/json_annotation.dart';

part 'activity_request.g.dart';

@JsonSerializable()
class CreateActivityRequest {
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

  CreateActivityRequest({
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

  factory CreateActivityRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateActivityRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CreateActivityRequestToJson(this);
}

@JsonSerializable()
class UpdateActivityRequest {
  final String? activityId;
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
  final int? genderFilter;
  final int? privacy;
  final List<String>? tags;

  UpdateActivityRequest({
    this.activityId,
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
    this.genderFilter,
    this.privacy,
    this.tags,
  });

  factory UpdateActivityRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateActivityRequestFromJson(json);
  Map<String, dynamic> toJson() => _$UpdateActivityRequestToJson(this);
}
