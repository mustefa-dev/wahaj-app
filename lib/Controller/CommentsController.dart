import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:wahaj/Models/Comment.dart';
import 'package:wahaj/Services/API/comments.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class CommentsController extends GetxController {
  CommentsAPI commentsAPI = CommentsAPI();
  TextEditingController comment = TextEditingController();

  create(String user, String video) async {
    return await commentsAPI.create(comment.text, user, video).then((response) {
      comment.clear();
      return Comment.fromJson(response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}