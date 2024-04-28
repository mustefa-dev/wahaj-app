import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Services/API/students.dart';
import 'package:wahaj/models/CustomErrorException.dart';
import 'package:wahaj/models/Information.dart';
import 'package:wahaj/models/StudentDetails.dart';
import 'package:wahaj/models/TopThree.dart';

class StudentsController extends GetxController {
  StudentsAPI studentsAPI = StudentsAPI();
  StudentFullDetails? student;
  final AuthorizationController authorizationController = Get.find();
  List<TopThreeModal> topThree = [];
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  Information? governorate;
  Information? district;
  Information? school;
  Information? stage;
  File? image;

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
      await StreamingSharedPreferences.instance.then((prefs) {
        // prefs.setInt("id", response.data["id"]);
        // prefs.setString("user_id", response.data["user_id"]);
        // prefs.setString("name", response.data["name"]);
        // prefs.setString("phone_number", response.data["phone_number"]);
        // prefs.setString("email", response.data["email"]);
        // prefs.setString(
        //     "is_email_verified", response.data["is_email_verified"]);
        // prefs.setString("image", response.data["image"]);
        // prefs.setString("school_id", response.data["school_id"]);
        // prefs.setString("stage_id", response.data["stage_id"]);
        // prefs.setString("points", response.data["points"]);
      });
      clearAccount();
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {});
  }

  fullDetails() async {
    await studentsAPI.details().then((response) async {
      student = StudentFullDetails.fromJson(response.data);
      // await StreamingSharedPreferences.instance.then((prefs) {
      //   prefs.setInt("id", response.data["id"]);
      //   prefs.setString("user_id", response.data["user_id"]);
      //   prefs.setString("name", response.data["name"]);
      //   prefs.setString("phone_number", response.data["phone_number"]);
      //   prefs.setString("email", response.data["email"]);
      //   prefs.setString(
      //       "is_email_verified", response.data["is_email_verified"]);
      //   prefs.setString("image", response.data["image"]);
      //   prefs.setString("school_id", response.data["school_id"]);
      //   prefs.setString("stage_id", response.data["stage_id"]);
      //   prefs.setString("points", response.data["points"]);
      // });
      // clearAccount();
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {});
  }

  topThreeStudents() async {
    if (topThree.isNotEmpty) {
      return;
    }
    await studentsAPI.topThree().then((response) {
      topThree.insert(0, TopThreeModal(id: response.data[1]['id'], name: response.data[1]['name'], ibPoints: response.data[1]['ib_points'], image: "grey", degree: "2"));
      topThree.insert(1, TopThreeModal(id: response.data[0]['id'], name: response.data[0]['name'], ibPoints: response.data[0]['ib_points'], image: "gold", degree: "1"));
      topThree.insert(2, TopThreeModal(id: response.data[2]['id'], name: response.data[2]['name'], ibPoints: response.data[2]['ib_points'], image: "bronze", degree: "3"));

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
