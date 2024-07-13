import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Controller/CommentsController.dart';
import 'package:wahaj/Controller/VideoController.dart';
import 'package:wahaj/View/lecturer/widget/commentWidget.dart';
import 'package:wahaj/View/widget/form/textField.dart';

class LecturerCommentsWidget extends StatefulWidget {
  final String id;
  const LecturerCommentsWidget({super.key, required this.id});

  @override
  State<LecturerCommentsWidget> createState() => _LecturerCommentsWidgetState();
}

class _LecturerCommentsWidgetState extends State<LecturerCommentsWidget> {
  final VideoController videoController = Get.find();
  final CommentsController commentsController = Get.find();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          !videoController.hasData ? const SizedBox() : Column(
            children: videoController.commentList!.data
                .map((e) => CommentRowWidget(comment: e))
                .toList(),
          ),
          if(videoController.hasMore) Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color.fromRGBO(9, 153, 151, 0.07),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset("assets/svg/chat.svg",),
                const SizedBox(width: 4,),
                Text(
                  videoController.commentList!.data.length.toString(),
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ],
            ),
          ),
          CustomTextField(
            controller: commentsController.comment,
            label: '',
            hint: 'writeComment',
            hideLabel: true,
            notRequired: true,
            suffix: loading ? const CircularProgressIndicator.adaptive() : InkWell(
              onTap: () async {
                if(commentsController.comment.text.isEmpty) return;

                final AuthorizationController auth = Get.find();
                setState(() {
                  loading = true;
                });
                await commentsController.create(auth.id!, widget.id).then((value) {
                  setState(() {
                    videoController.commentList!.data.add(value);
                  });
                }).catchError((error) {

                }).whenComplete(() {
                  setState(() {
                    loading = false;
                  });
                });
              },
              child: Icon(
                Icons.send,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ),
          const SizedBox(height: 400,),
        ],
      ),
    );
  }
}
