import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:wahaj/Controller/CommentsController.dart';
import 'package:wahaj/Models/Comment.dart';
import 'package:wahaj/Models/ReplayList.dart';
import 'package:wahaj/View/lecturer/widget/ReplayWidget.dart';
import 'package:wahaj/View/widget/custom/image.dart';
import 'package:wahaj/View/widget/form/textField.dart';

class CommentRowWidget extends StatefulWidget {
  final Comment comment;
  const CommentRowWidget({super.key, required this.comment});

  @override
  State<CommentRowWidget> createState() => _CommentRowWidgetState();
}

class _CommentRowWidgetState extends State<CommentRowWidget> {
  final CommentsController commentsController = Get.find();
  ReplayListModal? replay;
  bool loading = false;
  bool expanded = false;
  bool replayEditor = false;
  bool createReplay = false;
  String? message;

  @override
  Widget build(BuildContext context) {
    return Padding(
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
                image: widget.comment.userImage,
              ),
              const SizedBox(
                width: 8,
              ),
              Text.rich(
                textAlign: TextAlign.start,
                TextSpan(
                  children: [
                    TextSpan(
                      text: "${widget.comment.userName} ",
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    TextSpan(
                      text: " ${Jiffy.parse(widget.comment.updatedAt).fromNow()}",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          Text(
            widget.comment.text,
            style: Theme.of(context).textTheme.displaySmall,
          ),
          const SizedBox(
            height: 8,
          ),
          Row(
            children: [
              GestureDetector(
                  onTap: () {
                    setState(() {
                      replayEditor = !replayEditor;
                    });
                  },
                  child: Text(
                    "replay".tr,
                    style: Theme.of(context).textTheme.bodySmall,
                  )),
              const SizedBox(
                width: 20,
              ),
              if (widget.comment.repliesCount != "0")
                loading
                    ? const CircularProgressIndicator.adaptive()
                    : GestureDetector(
                        onTap: () async {
                          if (expanded) {
                            setState(() {
                              expanded = !expanded;
                              replay = null;
                            });
                            return;
                          } else {
                            setState(() {
                              loading = true;
                            });
                            await commentsController
                                .replays(widget.comment.id)
                                .then((value) {
                                  setState(() {
                                    expanded = true;
                                    replay = value;
                                  });
                                })
                                .catchError((e) {})
                                .whenComplete(() {
                                  setState(() {
                                    loading = false;
                                  });
                                });
                          }
                        },
                        child: Row(
                          children: [
                            Text(
                              "${"view".tr} ${widget.comment.repliesCount} ${"replay".tr}",
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Icon(
                              expanded
                                  ? Icons.keyboard_arrow_up
                                  : Icons.keyboard_arrow_down,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(right: Get.locale!.languageCode == 'ar' ? 40 : 0, left: Get.locale!.languageCode == 'en' ? 40 : 0),
            child: Column(
              children: [
                if (replay != null) ...replay!.data.map((e) => ReplayRowWidget(replay: e)),
                if(replayEditor) CustomTextField(
                  controller: commentsController.replay,
                  label: '',
                  hint: 'writeReplay',
                  hideLabel: true,
                  notRequired: true,
                  suffix: createReplay ? const CircularProgressIndicator.adaptive() : InkWell(
                    onTap: () async {
                      if(commentsController.replay.text.isEmpty) return;
                      setState(() {
                        createReplay = true;
                      });
                      await commentsController.reply(widget.comment.id, replay).then((value) {
                        setState(() {
                          // replay.data.add(value);
                          widget.comment.repliesCount = (int.parse(widget.comment.repliesCount) + 1).toString();

                        });
                      }).catchError((error) {

                      }).whenComplete(() {
                        setState(() {
                          createReplay = false;
                        });
                      });
                    },
                    child: Icon(
                      Icons.send,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
