import 'package:wahaj/Models/City.dart';
import 'package:wahaj/Models/CourseSubscription.dart';
import 'package:wahaj/Models/Governorate.dart';
import 'package:wahaj/Models/School.dart';
import 'package:wahaj/Models/Services.dart';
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

  StudentFullDetails(
      {required this.id,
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
      required this.subscriptions});

  factory StudentFullDetails.fromJson(Map<String, dynamic> json) {
    return StudentFullDetails(
      id: json['id'].toString(),
      userID: json['user_id'].toString(),
      name: json['name'],
      mobile: json['phone_number'],
      email: json['email'],
      emailVerified: json['is_email_verified'].toString(),
      image: json['image'],
      points: json['points'].toString(),
      ibPoints: json['ib_points'].toString(),
      school: School.fromJson(json['school']),
      stage: Stage.fromJson(json['stage']),
      governorate: Governorate.fromJson(json['governorate']),
      city: City.fromJson(json['city']),
      subscriptions: getCourseSubscriptionList(json['subscriptions']),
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
