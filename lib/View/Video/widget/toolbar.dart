import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:video_player/video_player.dart';
import 'package:wahaj/Models/CourseVideo.dart';
import 'package:wahaj/Services/video.dart';
import 'package:wahaj/View/Video/fullScreen.dart';

class VideoToolBar extends StatelessWidget {
  final VideoPlayerController controller;
  final VoidCallback update;
  final String? title;
  final bool collapse;
  final CourseVideo? video;
  const VideoToolBar({super.key, this.video, this.title, required this.controller, required this.update,  required this.collapse,});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, VideoPlayerValue value, child) {
        //Do Something with the value.
        return Positioned(
            bottom: 12.3,
            right: 17,
            left: 17,
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                if(video != null) Wrap(
                  crossAxisAlignment:
                  WrapCrossAlignment.center,
                  children: [
                    Text(
                     video!.title,
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge,
                    ),
                    Text(
                        Get.locale!.languageCode ==
                            'ar'
                            ? video!.descriptionAR
                            : video!.descriptionEN,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall!
                          .copyWith(
                          color: Colors.white70),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 8.0),
                  child: LinearPercentIndicator(
                      lineHeight: 12.0,
                      percent: getVideoPercentage(controller),
                      padding: EdgeInsets.zero,
                      isRTL: (Get.locale!.languageCode ==
                          "ar"),
                      backgroundColor: Colors.white38,
                      progressColor:
                      Theme.of(context).cardColor,
                      barRadius:
                      const Radius.circular(20)),
                ),
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${getVideoDuration(controller)} / ${getVideoPosition(controller)}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge!
                          .copyWith(
                          fontSize: 14,
                          fontWeight:
                          FontWeight.normal),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                          color:
                          Theme.of(context).cardColor,
                          borderRadius:
                          BorderRadius.circular(5)),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (controller.value
                                  .playbackSpeed ==
                                  2) {
                                controller
                                    .setPlaybackSpeed(
                                    1.0);
                              } else {
                                controller.setPlaybackSpeed(
                                    controller.value
                                        .playbackSpeed +
                                        0.25);
                              }
                              update();
                            },
                            child: Text(
                              "${controller.value.playbackSpeed}x",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall,
                            ),
                          ),
                          VerticalDivider(
                            width: 10,
                            thickness: 1,
                            color: Colors.grey.shade300,
                          ),
                          GestureDetector(
                            onTap: () {
                              if(collapse == false) {
                                Navigator.push(context, MaterialPageRoute(
                                    builder: (builder) =>
                                        FullScreenVideoMode(video: video!,  )));
                              } else {
                                Navigator.pop(context);
                              }
                            },
                            child: SvgPicture.asset(
                                "assets/svg/${collapse ? 'collapse' : 'screen_size'}.svg", color: Colors.grey, width: 15,),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ],
            ));
      },
    );
  }
}
