import 'package:wahaj/models/City.dart';
import 'package:wahaj/models/Governorate.dart';
import 'package:wahaj/models/School.dart';
import 'package:wahaj/models/Stage.dart';

class StudentFullDetails {
  final int id;
  final String userID;
  final String name;
  final String mobile;
  final String email;
  final String emailVerified;
  final String image;
  final String points;
  final String ibPoints;
  final School school;
  final Stage stage;
  final Governorate governorate;
  final City city;
  final List<dynamic> subscriptions;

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
      id: json['id'],
      userID: json['user_id'],
      name: json['name'],
      mobile: json['phone_number'],
      email: json['email'],
      emailVerified: json['is_email_verified'],
      image: json['image'],
      points: json['points'],
      ibPoints: json['ib_points'],
      school: School.fromJson(json['school']),
      stage: Stage.fromJson(json['stage']),
      governorate: Governorate.fromJson(json['governorate']),
      city: City.fromJson(json['city']),
      subscriptions: json['subscriptions'],
    );
  }

// "school":{"id":3,"name_ar":"مدرسة المستنصرية الثانوية","name_en":"Al-Mustansiriya Secondary School","address":"Al-Mustansiriya Secondary School","city_id":"27"},
// "stage":{"id":3,"name_ar":"الثالث الابتدائي","name_en":"Third Primary","sequence":"3"},
// "governorate":{"id":1,"name_en":"Baghdad","name_ar":"بغداد"},
// "city":{"id":48,"name_en":"Al-Rashidiya","name_ar":"الرشيدية","governorate_id":"1"},
// "subscriptions":[]}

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
