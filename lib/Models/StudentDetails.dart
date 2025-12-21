import 'package:wahaj/Models/City.dart';
import 'package:wahaj/Models/CourseSubscription.dart';
import 'package:wahaj/Models/Governorate.dart';
import 'package:wahaj/Models/School.dart';
import 'package:wahaj/Models/Stage.dart';

class StudentFullDetails {
  final String id;
  final String userID;
  String name;
  String mobile;
  String email;
  final String emailVerified;
  final String image;
  final String points;
  final String ibPoints;
  final School school;
  final Stage stage;
  final Governorate governorate;
  final City city;
  final List<CourseSubscription> subscriptions;

  StudentFullDetails({
    required this.id,
    required this.userID,
    required this.name,
    required this.mobile,
    required this.email,
    required this.emailVerified,
    required this.image,
    required this.points,
    required this.ibPoints,
    required this.school,
    required this.stage,
    required this.governorate,
    required this.city,
    required this.subscriptions,
  });

  factory StudentFullDetails.fromJson(Map<String, dynamic> json) {
    // Handle both old API format and new C# backend format

    // Check if it's the new backend format (camelCase with flat structure)
    final isNewFormat = json.containsKey('fullName') || json.containsKey('stageName');

    if (isNewFormat) {
      return StudentFullDetails(
        id: json['id']?.toString() ?? '',
        userID: json['id']?.toString() ?? '',
        name: json['fullName'] ?? json['name'] ?? '',
        mobile: json['phoneNumber'] ?? json['phone_number'] ?? '',
        email: json['email'] ?? '',
        emailVerified: (json['isActive'] ?? json['is_email_verified'] ?? false).toString(),
        image: json['imageUrl'] ?? json['image'] ?? '',
        points: (json['points'] ?? 0).toString(),
        ibPoints: (json['ibPoints'] ?? json['ib_points'] ?? 0).toString(),
        school: School(
          id: json['schoolId']?.toString() ?? '',
          name: json['schoolName'] ?? '',
        ),
        stage: Stage(
          id: json['stageId']?.toString() ?? '',
          name: json['stageName'] ?? '',
        ),
        governorate: Governorate(
          id: json['governorateId']?.toString() ?? '',
          name: json['governorateName'] ?? '',
        ),
        city: City(
          id: json['cityId']?.toString() ?? '',
          name: json['cityName'] ?? '',
          governorateID: json['governorateId']?.toString() ?? '',
        ),
        subscriptions: [], // Will be loaded separately if needed
      );
    }

    // Old format (snake_case with nested objects)
    return StudentFullDetails(
      id: json['id']?.toString() ?? '',
      userID: json['user_id']?.toString() ?? '',
      name: json['name'] ?? '',
      mobile: json['phone_number'] ?? '',
      email: json['email'] ?? '',
      emailVerified: (json['is_email_verified'] ?? false).toString(),
      image: json['image'] ?? '',
      points: (json['points'] ?? 0).toString(),
      ibPoints: (json['ib_points'] ?? 0).toString(),
      school: json['school'] != null ? School.fromJson(json['school']) : School(id: '', name: ''),
      stage: json['stage'] != null ? Stage.fromJson(json['stage']) : Stage(id: '', name: ''),
      governorate: json['governorate'] != null ? Governorate.fromJson(json['governorate']) : Governorate(id: '', name: ''),
      city: json['city'] != null ? City.fromJson(json['city']) : City(id: '', name: '', governorateID: ''),
      subscriptions: json['subscriptions'] != null ? getCourseSubscriptionList(json['subscriptions']) : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userID,
      'name': name,
      'phone_number': mobile,
      'email': email,
      'is_email_verified': emailVerified,
      'image': image,
      'points': points,
      'ib_points': ibPoints,
      'school': school.toJson(),
      'stage': stage.toJson(),
      'governorate': governorate.toJson(),
      'city': city.toJson(),
      'subscriptions': subscriptions,
    };
  }
}
