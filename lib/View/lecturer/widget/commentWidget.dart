import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.shade200,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User Info Row
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).primaryColor.withOpacity(0.3),
                    width: 2,
                  ),
                ),
                child: ImageWidget(
                  width: 40,
                  height: 40,
                  shape: BoxShape.circle,
                  image: widget.comment.userImage,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.comment.userName,
                      style: Theme.of(context).textTheme.displaySmall!.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      widget.comment.updatedAt.isNotEmpty
                          ? Jiffy.parse(widget.comment.updatedAt).fromNow()
                          : '',
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Comment Text
          Text(
            widget.comment.text,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),

          // Actions Row
          Row(
            children: [
              // Reply Button
              GestureDetector(
                onTap: () {
                  setState(() {
                    replayEditor = !replayEditor;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        "assets/svg/chat.svg",
                        width: 14,
                        height: 14,
                        colorFilter: ColorFilter.mode(
                          Theme.of(context).primaryColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "replay".tr,
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // View Replies Button
              if (widget.comment.repliesCount != "0")
                loading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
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
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "${"view".tr} ${widget.comment.repliesCount} ${"replay".tr}",
                                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                  color: Colors.grey.shade700,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                expanded
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                                color: Colors.grey.shade700,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ),
            ],
          ),

          // Replies Section
          if (replay != null || replayEditor)
            Container(
              margin: EdgeInsets.only(
                top: 12,
                right: Get.locale!.languageCode == 'ar' ? 24 : 0,
                left: Get.locale!.languageCode == 'en' ? 24 : 0,
              ),
              padding: const EdgeInsets.only(
                left: 12,
                right: 12,
              ),
              decoration: BoxDecoration(
                border: Border(
                  left: Get.locale!.languageCode == 'en'
                      ? BorderSide(
                          color: Theme.of(context).primaryColor.withOpacity(0.3),
                          width: 2,
                        )
                      : BorderSide.none,
                  right: Get.locale!.languageCode == 'ar'
                      ? BorderSide(
                          color: Theme.of(context).primaryColor.withOpacity(0.3),
                          width: 2,
                        )
                      : BorderSide.none,
                ),
              ),
              child: Column(
                children: [
                  // Replies List
                  if (replay != null)
                    ...replay!.data.map((e) => ReplayRowWidget(replay: e)),

                  // Reply Input
                  if (replayEditor)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: CustomTextField(
                        controller: commentsController.replay,
                        label: '',
                        hint: 'writeReplay',
                        hideLabel: true,
                        notRequired: true,
                        suffix: createReplay
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : InkWell(
                                onTap: () async {
                                  if (commentsController.replay.text.isEmpty) return;
                                  setState(() {
                                    createReplay = true;
                                  });
                                  await commentsController
                                      .reply(widget.comment.id, replay)
                                      .then((value) {
                                        setState(() {
                                          widget.comment.repliesCount =
                                              (int.parse(widget.comment.repliesCount) + 1)
                                                  .toString();
                                        });
                                      })
                                      .catchError((error) {})
                                      .whenComplete(() {
                                        setState(() {
                                          createReplay = false;
                                        });
                                      });
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).primaryColor,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.send,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ),
                              ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
