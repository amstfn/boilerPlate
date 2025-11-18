import 'package:flutter_test/flutter_test.dart';
import 'package:boilerplate/data/api/models/activity_models.dart';
import 'package:boilerplate/data/api/models/activity_response.dart';

void main() {
  group('Activity Models Serialization', () {
    test('CreateActivityCommand can be created and converted to JSON', () {
      final cmd = CreateActivityCommand(
        hostId: 'host123',
        title: 'Hiking Trip',
        description: 'Join us for a nice hike',
        minAge: 18,
        maxAge: 65,
      );
      final json = cmd.toJson();

      expect(json['hostId'], 'host123');
      expect(json['title'], 'Hiking Trip');
      expect(json['description'], 'Join us for a nice hike');
      expect(json['minAge'], 18);
      expect(json['maxAge'], 65);
    });

    test('CreateActivityCommand can be created from JSON', () {
      final json = {
        'hostId': 'host123',
        'title': 'Hiking Trip',
        'description': 'Join us for a nice hike',
        'minAge': 18,
        'maxAge': 65,
      };
      final cmd = CreateActivityCommand.fromJson(json);

      expect(cmd.hostId, 'host123');
      expect(cmd.title, 'Hiking Trip');
      expect(cmd.description, 'Join us for a nice hike');
      expect(cmd.minAge, 18);
      expect(cmd.maxAge, 65);
    });

    test('UpdateActivityCommand can be created and converted to JSON', () {
      final cmd = UpdateActivityCommand(
        activityId: 'activity123',
        hostId: 'host123',
        title: 'Updated Hiking Trip',
      );
      final json = cmd.toJson();

      expect(json['activityId'], 'activity123');
      expect(json['hostId'], 'host123');
      expect(json['title'], 'Updated Hiking Trip');
    });

    test('ActivityResponse can be created from JSON', () {
      final json = {
        'id': 'activity123',
        'hostId': 'host123',
        'title': 'Hiking Trip',
        'description': 'Join us for a nice hike',
        'minAge': 18,
        'maxAge': 65,
      };
      final response = ActivityResponse.fromJson(json);

      expect(response.id, 'activity123');
      expect(response.hostId, 'host123');
      expect(response.title, 'Hiking Trip');
      expect(response.minAge, 18);
      expect(response.maxAge, 65);
    });

    test('ActivityResponse can be converted to JSON', () {
      final response = ActivityResponse(
        id: 'activity123',
        hostId: 'host123',
        title: 'Hiking Trip',
      );
      final json = response.toJson();

      expect(json['id'], 'activity123');
      expect(json['hostId'], 'host123');
      expect(json['title'], 'Hiking Trip');
    });
  });
}
