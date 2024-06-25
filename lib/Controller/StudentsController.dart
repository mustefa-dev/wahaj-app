import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Controller/UserSessionController.dart';
import 'package:wahaj/Models/CourseSubscription.dart';
import 'package:wahaj/Models/StudentCourse.dart';
import 'package:wahaj/Models/StudentRank.dart';
import 'package:wahaj/Services/API/students.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Models/Information.dart';
import 'package:wahaj/Models/StudentDetails.dart';
import 'package:wahaj/Models/TopThree.dart';

class StudentsController extends GetxController {
  StudentsAPI studentsAPI = StudentsAPI();
  StudentFullDetails? student;
  final AuthorizationController authorizationController = Get.find();
  List<TopThreeModal> topThree = [];
  List<StudentRank> ranking = [];
  List<StudentCourse> course = [];
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  Information? governorate;
  Information? district;
  Information? school;
  Information? stage;
  File? image;
  int? selected;

  bool get show => (topThree.isNotEmpty && topThree.length == 3);

  getRecentSubscribed() {
    String date = student!.subscriptions.isEmpty ? '' : student!.subscriptions[0].endDate;
    String name = student!.subscriptions.isEmpty ? '' : Get.locale!.languageCode == 'ar' ? student!.subscriptions[0].subscriptionPackageNameAR :  student!.subscriptions[0].subscriptionPackageNameEN;

    for(CourseSubscription course in student!.subscriptions) {
      DateTime lastDate = DateTime.parse(date);
      DateTime courseDate = DateTime.parse(course.endDate);
     if(lastDate.isBefore(courseDate) ) {
       date = course.endDate;
       name = Get.locale!.languageCode == 'ar' ? course.subscriptionPackageNameAR : course.subscriptionPackageNameEN;
     }
    }
    return {'date': date, 'name': name };
  }

  bool subscribed(id) {
    if(student == null) return false;

    for(CourseSubscription item in student!.subscriptions) {
      for(Information course in item.courses) {
        if(course.id == id) {
          return true;
        }
      }
    }
    return false;
  }

  set select(File i) {
    image = i;
  }

  register() async {
    await studentsAPI
        .register(
            name.text,
            email.text,
            authorizationController.password.text,
            image!,
            governorate!.id.toString(),
            district!.id.toString(),
            school!.id.toString(),
            stage!.id.toString())
        .then((response) async {
      final UserSessionController userSessionController = Get.find();
      await userSessionController.create();
      clearAccount();
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {});
  }

  fullDetails([bool? update]) async {
    await StreamingSharedPreferences.instance.then((prefs) async {
      String info = prefs.getString("student", defaultValue: '').getValue();

      if(info.isEmpty == true || update != null) {
        await studentsAPI.details().then((response) async {
          prefs.setString("student", json.encode(response.data));
          student = StudentFullDetails.fromJson(response.data);
        }).catchError((onError) {
          throw CustomErrorException(onError).toString();
        }).whenComplete(() {});
      } else {
        student = StudentFullDetails.fromJson(json.decode(info));
      }
    });
  }

  changePhoneNumber(String phone) async {
    await StreamingSharedPreferences.instance.then((prefs) {
      String info = prefs.getString("student", defaultValue: '').getValue();
      dynamic data = json.decode(info);
      data['phone_number'] = phone;
      student!.mobile = phone;
      prefs.setString("student", json.encode(data));
    });
  }

  changeName(String name) async {
    await StreamingSharedPreferences.instance.then((prefs) {
      String info = prefs.getString("student", defaultValue: '').getValue();
      dynamic data = json.decode(info);
      data['name'] = name;
      student!.name = name;
      prefs.setString("student", json.encode(data));
    });
  }

  changeEmail(String value) async {
    await StreamingSharedPreferences.instance.then((prefs) {
      String info = prefs.getString("student", defaultValue: '').getValue();
      dynamic data = json.decode(info);
      data['email'] = value;
      student!.email = value;
      prefs.setString("student", json.encode(data));
    });
  }

  topThreeStudents() async {
    if (topThree.isNotEmpty) {
      return;
    }

    topThree = [];
    await studentsAPI.topThree().then((response) {
      List<dynamic> data = response.data;
      if(data.length != 3) return;

      topThree.insert(0, TopThreeModal(id: response.data[1]['id'].toString(), name: response.data[1]['name'], ibPoints: response.data[1]['ib_points'].toString(), cup: "grey", degree: "2", image: response.data[1]['image']));
      topThree.insert(1, TopThreeModal(id: response.data[0]['id'].toString(), name: response.data[0]['name'], ibPoints: response.data[0]['ib_points'].toString(), cup: "gold", degree: "1", image: response.data[0]['image']));
      topThree.insert(2, TopThreeModal(id: response.data[2]['id'].toString(), name: response.data[2]['name'], ibPoints: response.data[2]['ib_points'].toString(), cup: "bronze", degree: "3", image: response.data[2]['image']));

    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {});
  }

  topTenStudents() async {
    ranking = [];
    await studentsAPI.ranking().then((response) {
      response.data['topTenStudentRank'].forEach((item) {
        ranking.add(StudentRank.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {});
  }

  myCourses(int id) async {
    if(selected == id) return;

    selected = id;
    course = [];
    await studentsAPI.courses(id).then((response) async {
      response.data.forEach((item) {
        course.add(StudentCourse.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {});
  }

  clearAccount() {
    name.clear();
    email.clear();
    governorate = null;
    district = null;
    school = null;
    image = null;
  }
}
