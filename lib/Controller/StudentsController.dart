import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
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
      clearAccount();
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    }).whenComplete(() {});
  }

  fullDetails() async {
    await StreamingSharedPreferences.instance.then((prefs) async {
      String info = prefs.getString("student", defaultValue: '').getValue();

      if(info.isEmpty == true) {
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

  topTenStudents() async {
    await studentsAPI.ranking().then((response) {
      response.data['topTenStudentRank'].forEach((item) {
        ranking.add(StudentRank.fromJson(item));
      });

      // topThree.insert(0, TopThreeModal(id: response.data[1]['id'], name: response.data[1]['name'], ibPoints: response.data[1]['ib_points'], image: "grey", degree: "2"));
      // topThree.insert(1, TopThreeModal(id: response.data[0]['id'], name: response.data[0]['name'], ibPoints: response.data[0]['ib_points'], image: "gold", degree: "1"));
      // topThree.insert(2, TopThreeModal(id: response.data[2]['id'], name: response.data[2]['name'], ibPoints: response.data[2]['ib_points'], image: "bronze", degree: "3"));
      // {"currentStudentRank":{"id":15,"name":"heba","student_image":"https://api.wahaj.ibtikar-company.com/storage/images/n2DKerhvhbaWrQoJ8Mb3.jpg","points":"0"},
      //
      // "topTenStudentRank":[
      //   {"id":5,"name":"Ms. Isabelle Swift","student_image":"https://via.placeholder.com/640x480.png/00bb00?text=corporis","points":"969731245"},
      // {"id":9,"name":"Yvonne King DVM","student_image":"https://via.placeholder.com/640x480.png/0066aa?text=optio","points":"897835683"},
      // {"id":10,"name":"Arnold Schimmel III","student_image":"https://via.placeholder.com/640x480.png/002233?text=voluptas","points":"83442988"},
      // {"id":7,"name":"Johnpaul Baumbach","student_image":"https://via.placeholder.com/640x480.png/003322?text=dolorum","points":"7099803"},
      // {"id":2,"name":"murtaza nazar","student_image":"https://via.placeholder.com/640x480.png/009933?text=explicabo","points":"639043"},
      // {"id":8,"name":"Bessie Cormier DVM","student_image":"https://via.placeholder.com/640x480.png/00bb22?text=quia","points":"133"},{
      //
      //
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
