import 'package:wahaj/models/Chapter.dart';
import 'package:wahaj/models/Course.dart';
import 'package:wahaj/models/SubjectCourse.dart';
import 'package:wahaj/models/Topic.dart';
import 'package:wahaj/models/Video.dart';
import 'package:wahaj/models/File.dart';

List<SubjectCourse> getCoursesList(List<dynamic> items) {
  List<SubjectCourse> list = [];
  for (var element in items) {
    try {
      SubjectCourse modal = SubjectCourse.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}

List<Chapter> getChaptersList(List<dynamic> items) {
  List<Chapter> list = [];
  for (var element in items) {
    try {
      Chapter modal = Chapter.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}

List<Topic> getTopicsList(List<dynamic> items) {
  List<Topic> list = [];
  for (var element in items) {
    try {
      Topic modal = Topic.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}

List<Video> getVideosList(List<dynamic> items) {
  List<Video> list = [];
  for (var element in items) {
    try {
      Video modal = Video.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}

List<File> getFilesList(List<dynamic> items) {
  List<File> list = [];
  for (var element in items) {
    try {
      File modal = File.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}
