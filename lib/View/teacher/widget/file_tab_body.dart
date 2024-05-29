import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/CoursesController.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class FileExpandedTabBody extends StatelessWidget {
  const FileExpandedTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    final CoursesController coursesController = Get.find();
    return coursesController.courseDetails!.subject.files.isEmpty ? const NoDataErrorException() : Column(
        children: coursesController.courseDetails!.subject.files.map((file) => Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: file.isFree == "0"
                                    ? Theme.of(context)
                                    .primaryColor
                                    : Theme.of(context)
                                    .disabledColor),
                            child: SvgPicture.asset(
                                file.isFree == "0"
                                    ? "assets/svg/checkmark.svg"
                                    : "assets/svg/lock.svg"),
                          ),
                          if(coursesController.courseDetails!.subject.files.indexOf(file) != (coursesController.courseDetails!.subject.files.length - 1)) SizedBox(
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
                        width: 16,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              Get.locale!.languageCode == "ar"
                                  ? file.descriptionAR
                                  : file.descriptionEN,
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall,
                            ),
                            Text(
                              "سوف تتعلمها معي",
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
                SvgPicture.asset("assets/svg/pdf.svg", width: 20, height: 20,)
              ],
            ))).toList(),
    );
  }
}
