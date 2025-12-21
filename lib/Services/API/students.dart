import 'dart:io';
import 'package:dio/dio.dart';
import 'package:wahaj/Services/API/DIO/client.dart';

class StudentsAPI {
  DioClient dioClient = DioClient();

  Future register(String name, String email, String password, File? image, String governorate, String city, String school, String stage) async {
    FormData form = FormData();
    form.fields.add(MapEntry('name', name));
    form.fields.add(MapEntry('email', email));
    form.fields.add(MapEntry('password', password));
    if(image != null) {
      form.files.add(MapEntry('image',
        await MultipartFile.fromFile(image.path)));
    }
    form.fields.add(MapEntry('city_id', city));
    form.fields.add(MapEntry('governorate_id', governorate));
    form.fields.add(MapEntry('school_id', school));
    form.fields.add(MapEntry('stage_id', stage));

    return await dioClient.dio.post('students', data: form);
  }


  Future details() async {
    return await dioClient.dio.get('students/full-details');
  }

  Future topThree() async {
    return await dioClient.dio.get('students/top-three-by-ib-points');
  }

  Future ranking() async {
    return await dioClient.dio.get('students/student-ranking');
  }

  Future bundles(String id) async {
    return await dioClient.dio.get('students/my-courses?subject_id=$id');
  }


}