// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivityResponse _$ActivityResponseFromJson(Map<String, dynamic> json) =>
    ActivityResponse(
      id: json['id'] as String?,
      hostId: json['hostId'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      startTime: json['startTime'] == null
          ? null
          : DateTime.parse(json['startTime'] as String),
      endTime: json['endTime'] == null
          ? null
          : DateTime.parse(json['endTime'] as String),
      isOnline: json['isOnline'] as bool?,
      province: json['province'] as String?,
      city: json['city'] as String?,
      place: json['place'] as String?,
      lat: (json['lat'] as num?)?.toDouble(),
      long: (json['long'] as num?)?.toDouble(),
      cost: (json['cost'] as num?)?.toDouble(),
      costType: (json['costType'] as num?)?.toInt(),
      participants: (json['participants'] as num?)?.toInt(),
      minAge: (json['minAge'] as num?)?.toInt(),
      maxAge: (json['maxAge'] as num?)?.toInt(),
      genderRestriction: json['genderRestriction'] as String?,
      privacy: (json['privacy'] as num?)?.toInt(),
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$ActivityResponseToJson(ActivityResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'hostId': instance.hostId,
      'title': instance.title,
      'description': instance.description,
      'startTime': instance.startTime?.toIso8601String(),
      'endTime': instance.endTime?.toIso8601String(),
      'isOnline': instance.isOnline,
      'province': instance.province,
      'city': instance.city,
      'place': instance.place,
      'lat': instance.lat,
      'long': instance.long,
      'cost': instance.cost,
      'costType': instance.costType,
      'participants': instance.participants,
      'minAge': instance.minAge,
      'maxAge': instance.maxAge,
      'genderRestriction': instance.genderRestriction,
      'privacy': instance.privacy,
      'tags': instance.tags,
    };
