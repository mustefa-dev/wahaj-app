import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Controller/CommentsController.dart';
import 'package:wahaj/Controller/VideoController.dart';
import 'package:wahaj/Models/Comment.dart';
import 'package:wahaj/View/widget/custom/image.dart';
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
  String? message;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          !videoController.hasData ? const SizedBox() : Column(
            children: videoController.commentList!.data
                .map((e) => Padding(
                      padding: const EdgeInsets.only(bottom: 20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              ImageWidget(
                                width: 30,
                                height: 30,
                                shape: BoxShape.circle,
                                image: e.userImage,
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              Text.rich(
                                textAlign: TextAlign.start,
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "${e.userName} ",
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall,
                                    ),
                                    TextSpan(
                                      text: Jiffy.parse(e.updatedAt).fromNow(),
                                      style:
                                          Theme.of(context).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  e.text,
                                  style: Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                              // Row(
                              //   crossAxisAlignment: CrossAxisAlignment.start,
                              //   children: [
                              //     SvgPicture.asset(
                              //       "assets/svg/flip_forward.svg",
                              //       color: Theme.of(context)
                              //           .colorScheme
                              //           .onSurface,
                              //       width: 18,
                              //     ),
                              //     const SizedBox(
                              //       width: 4,
                              //     ),
                              //     Text(
                              //       e.repliesCount,
                              //       style: Theme.of(context)
                              //           .textTheme
                              //           .displaySmall,
                              //     ),
                              //   ],
                              // )
                            ],
                          ),
                        ],
                      ),
                    ))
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
