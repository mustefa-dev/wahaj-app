import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Models/Video.dart';
import 'package:wahaj/View/lecturer/lecturerPage.dart';

class VideoRecordRow extends StatelessWidget {
  final Video video;
  final bool subscribed;
  final bool lastIndex;
  const VideoRecordRow({Key? key, required this.video, required this.subscribed, required this.lastIndex}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final platform = Theme.of(context).platform;
    return GestureDetector(
      onTap: () {
        if (subscribed || video.isFree == "1") {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (builder) =>
                      LecturerPage(
                        id: video.id,
                        platform: platform,
                      )));
        }
      },
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 35,
                height: 35,
                padding:
                const EdgeInsets
                    .all(7),
                decoration: BoxDecoration(
                    shape:
                    BoxShape.circle,
                    border: Border.all(
                        width: 1.2,
                        color: Theme.of(
                            context)
                            .disabledColor)),
                child: SvgPicture.asset(
                  "assets/svg/${(subscribed || video.isFree == "1" )? 'play' : 'lock'}.svg",
                  width: 17,
                  height: 17,
                ),
              ),
              if (lastIndex)
                SizedBox(
                  width: 20,
                  height: 31,
                  child:
                  VerticalDivider(
                    width: 10,
                    thickness: 1,
                    color: Theme.of(
                        context)
                        .disabledColor,
                  ),
                )
            ],
          ),
          const SizedBox(
            width: 14,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [
                if(video.title != null) Text(
                  video.title!,
                  style: Theme.of(
                      context)
                      .textTheme
                      .displaySmall,
                  overflow:
                  TextOverflow
                      .ellipsis,
                  maxLines: 1,
                ) else const SizedBox(),
                if (video.descriptionEN !=
                    null &&
                    video.descriptionAR !=
                        null)
                  Text(
                    Get.locale!.languageCode ==
                        "ar"
                        ? video
                        .descriptionAR!
                        : video
                        .descriptionEN!,
                    style: Theme.of(
                        context)
                        .textTheme
                        .bodySmall,
                    overflow:
                    TextOverflow
                        .ellipsis,
                    maxLines: 1,
                  ) else Text(
                  "learnItWithMe".tr,
                  style:
                  Theme.of(context)
                      .textTheme
                      .bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
