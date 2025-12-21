import 'package:wahaj/Models/Choice.dart';
import 'package:wahaj/Models/Chapter.dart';
import 'package:wahaj/Models/Comment.dart';
import 'package:wahaj/Models/CommentList.dart';
import 'package:wahaj/Models/Bundle.dart';
import 'package:wahaj/Models/BundleSubscription.dart';
import 'package:wahaj/Models/Exam.dart';
import 'package:wahaj/Models/ExamChoice.dart';
import 'package:wahaj/Models/ExamQuestion.dart';
import 'package:wahaj/Models/Favorite.dart';
import 'package:wahaj/Models/FavoriteFile.dart';
import 'package:wahaj/Models/FavoriteFileList.dart';
import 'package:wahaj/Models/FavoriteList.dart';
import 'package:wahaj/Models/IBScientificExperiment.dart';
import 'package:wahaj/Models/MatchExam.dart';
import 'package:wahaj/Models/MatchQuestion.dart';
import 'package:wahaj/Models/Question.dart';
import 'package:wahaj/Models/Replay.dart';
import 'package:wahaj/Models/ReplayList.dart';
import 'package:wahaj/Models/Review.dart';
import 'package:wahaj/Models/ReviewList.dart';
import 'package:wahaj/Models/SubscriptionModal.dart';
import 'package:wahaj/Models/SubscriptionPackage.dart';
import 'package:wahaj/Models/Topic.dart';
import 'package:wahaj/Models/Video.dart';
import 'package:wahaj/Models/File.dart';

List<Bundle> getBundlesList(List<dynamic> items, String name_EN, String name_AR) {
  List<Bundle> list = [];
  for (var element in items) {
    // Only set subject names if not already provided by backend
    element['subject_name_ar'] ??= name_AR;
    element['subject_name_en'] ??= name_EN;
    // Handle both field names for compatibility
    element['last_update_date'] ??= element['last_updated_at'] ?? '';
    try {
      Bundle modal = Bundle.fromJson(element);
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

List<Comment> getCommentsList(List<dynamic> items) {
  List<Comment> list = [];
  for (var element in items) {
    try {
      Comment modal = Comment.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}

List<ExamQuestion> getQuestionList(List<dynamic> items) {
  List<ExamQuestion> list = [];
  for (var element in items) {
    try {
      ExamQuestion modal = ExamQuestion.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}

List<MatchQuestion> getMatchQuestionList(List<dynamic> items) {
  List<MatchQuestion> list = [];
  for (var element in items) {
    try {
      MatchQuestion modal = MatchQuestion.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}

List<Question> getChallengeQuestionList(List<dynamic> items) {
  List<Question> list = [];
  for (var element in items) {
    try {
      Question modal = Question.fromJson(element);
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

List<ExamChoice> getExamChoiceList(List<dynamic> items) {
  List<ExamChoice> list = [];
  for (var element in items) {
    try {
      ExamChoice modal = ExamChoice.fromJson(element);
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
  return list;
}

List<Comment> getCommentList(CommentListModal? item, List<dynamic> items) {
  List<Comment> list = (item != null) ? item.data : [];
  for (var element in items) {
    try {
      Comment modal = Comment.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}

List<FavoriteVideo> getFavoriteVideoList(FavoriteVideoListModal? item, List<dynamic> items) {
  List<FavoriteVideo> list = (item != null) ? item.data : [];
  for (var element in items) {
    try {
      FavoriteVideo modal = FavoriteVideo.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}

List<FavoriteFile> getFavoriteFileList(FavoriteFileListModal? item, List<dynamic> items) {
  List<FavoriteFile> list = (item != null) ? item.data : [];
  for (var element in items) {
    try {
      FavoriteFile modal = FavoriteFile.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}

List<IBScientificExperiment> getIBScientificExperimentList(
    List<dynamic> items) {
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

List<BundleSubscription> getBundleSubscriptionList(
    List<dynamic> items) {
  List<BundleSubscription> list = [];
  for (var element in items) {
    try {
      BundleSubscription modal = BundleSubscription.fromJson(element);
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

List<SubscriptionModal> getSubscriptionPackage(
    SubscriptionPackage? item, List<dynamic> items) {
  List<SubscriptionModal> list = (item != null) ? item.subscriptions : [];
  for (var element in items) {
    try {
      SubscriptionModal modal = SubscriptionModal.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  print(list);
  return list;
}

List<MatchExam> getMatchPagesList(List<dynamic> items){
  List<MatchExam> list = [];
  for (var element in items) {
    try {
      MatchExam modal = MatchExam.fromJson({
        'questions': element['questions'],
        'choices': element['choices'],
      });
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}

List<Replay> getReplayList(ReplayListModal? item, List<dynamic> items) {
  List<Replay> list = (item != null) ? item.data : [];
  for (var element in items) {
    try {
      Replay modal = Replay.fromJson(element);
      list.add(modal);
    } catch (e) {
      print(e);
    }
  }
  return list;
}