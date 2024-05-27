import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/CoursesController.dart';
import 'package:wahaj/View/lecturer/lecturerPage.dart';
import 'package:wahaj/View/widget/custom/noData.dart';
import 'package:wahaj/View/widget/custom/record.dart';

class LecturerExpandedTabBody extends StatelessWidget {
  const LecturerExpandedTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    final CoursesController coursesController = Get.find();
    return coursesController.courseDetails!.subject.chapters.isEmpty ? const NoDataErrorException() : Column(
        children: coursesController.courseDetails!.subject.chapters
            .map((chapter) => TabRecord(
                title: "${"chapter".tr} ${chapter.sequence}",
                description: Get.locale!.languageCode == "ar"
                    ? chapter.nameAR
                    : chapter.nameEN,
                children: chapter.topics
                    .map((topic) => GestureDetector(
                          onTap: () {
                            if (topic.videos.isNotEmpty) {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (builder) => const LecturerPage(
                                          url:
                                              "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4")));
                            }
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      children: [
                                        Container(
                                          width: 30,
                                          height: 30,
                                          padding: const EdgeInsets.all(7),
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  width: 1.2,
                                                  color: Theme.of(context)
                                                      .disabledColor)),
                                          child: SvgPicture.asset(
                                            "assets/svg/play.svg",
                                            width: 17,
                                            height: 17,
                                          ),
                                        ),
                                        if (chapter.topics.indexOf(topic) !=
                                            chapter.topics.length)
                                          SizedBox(
                                            width: 20,
                                            height: 31,
                                            child: VerticalDivider(
                                              width: 10,
                                              thickness: 1,
                                              color: Theme.of(context)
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
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            Get.locale!.languageCode == "ar"
                                                ? topic.nameAR
                                                : topic.nameEN,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall,
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 3,
                                          ),
                                          Text(
                                            "learnItWithMe".tr,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Container(
                                alignment: Alignment.center,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 4),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(24),
                                    border: Border.all(
                                        width: 1,
                                        color:
                                            Theme.of(context).disabledColor)),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Padding(
                                      padding:
                                          const EdgeInsets.only(bottom: 3.0),
                                      child: SvgPicture.asset(
                                        "assets/svg/clock.svg",
                                        width: 18,
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Text(
                                      "30:10 د",
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineSmall!
                                          .copyWith(
                                              fontWeight: FontWeight.normal),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ))
                    .toList()))
            .toList());
  }
}
