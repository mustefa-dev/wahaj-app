import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:wahaj/Models/Comment.dart';
import 'package:wahaj/Models/Replay.dart';
import 'package:wahaj/Models/ReplayList.dart';
import 'package:wahaj/Services/API/comments.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class CommentsController extends GetxController {
  CommentsAPI commentsAPI = CommentsAPI();
  TextEditingController comment = TextEditingController();
  TextEditingController replay = TextEditingController();

  create(String user, String video) async {
    return await commentsAPI.create(comment.text, user, video).then((response) {
      comment.clear();
      return Comment.fromJson(response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  replays(String id, [ReplayListModal? data]) async {
    return await commentsAPI.replays(id).then((response) {
      return ReplayListModal.fromJson(data, response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  reply(String comment, [ReplayListModal? data]) async {
    return await commentsAPI.replay(replay.text, comment).then((response) {
      replay.clear();
      return ReplayListModal.fromJson(data, {"data":[response.data],"pagination":{"total":1,"count":1,"per_page":15,"current_page":1,"total_pages":1}});
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }


}