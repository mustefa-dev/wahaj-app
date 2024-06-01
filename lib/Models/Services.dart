import 'package:wahaj/Models/Choice.dart';
import 'package:wahaj/Models/Chapter.dart';
import 'package:wahaj/Models/Exam.dart';
import 'package:wahaj/Models/IBScientificExperiment.dart';
import 'package:wahaj/Models/Review.dart';
import 'package:wahaj/Models/ReviewList.dart';
import 'package:wahaj/Models/SubjectCourse.dart';
import 'package:wahaj/Models/Topic.dart';
import 'package:wahaj/Models/Video.dart';
import 'package:wahaj/Models/File.dart';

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


List<Choice> getChoicesList(List<dynamic> items) {
  List<Choice> list = [];
  for (var element in items) {
    try {
      Choice modal = Choice.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}


List<Review> getReviewList(ReviewListModal? item, List<dynamic> items) {
  List<Review> list = (item != null) ? item.data : [];
  for (var element in items) {
    try {
      Review modal = Review.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  print(list);
  return list;
}

List<IBScientificExperiment> getIBScientificExperimentList(List<dynamic> items) {
  List<IBScientificExperiment> list = [];
  for (var element in items) {
    try {
      IBScientificExperiment modal = IBScientificExperiment.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}

List<Exam> getExamsList(List<dynamic> items) {
  List<Exam> list = [];
  for (var element in items) {
    try {
      Exam modal = Exam.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}
