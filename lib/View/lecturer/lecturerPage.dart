import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/CoursesController.dart';
import 'package:wahaj/Controller/FavoriteController.dart';
import 'package:wahaj/View/lecturer/widget/attachments.dart';
import 'package:wahaj/View/lecturer/widget/comments.dart';
import 'package:wahaj/View/lecturer/widget/videoPlayer.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/customTabBar.dart';

class LecturerPage extends StatefulWidget {
  const LecturerPage({super.key});

  @override
  State<LecturerPage> createState() => _LecturerPageState();
}

class _LecturerPageState extends State<LecturerPage> {
  final CoursesController coursesController = Get.find();
  final FavoriteController favoriteController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: CustomAppBar(title: coursesController.courseDetails!.teacherName,),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const VideoPlayerWidget(),
            const SizedBox(
              height: 16,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            height: 15,
                            child: VerticalDivider(
                              color: Theme.of(context).primaryColor,
                              width: 15,
                              thickness: 2,
                            ),
                          ),
                          Text(
                            "description".tr,
                            style: Theme.of(context).textTheme.headlineMedium,
                          )
                        ],
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () async {
                              // await favoriteController.makeVideoFavorite("id")
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 10),
                              decoration: BoxDecoration(
                                  color: Theme.of(context).disabledColor,
                                  borderRadius: BorderRadius.circular(16)),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  SvgPicture.asset("assets/svg/heart2.svg", width: 18, height: 18,),
                                  const SizedBox(
                                    width: 4,
                                  ),
                                  Text(
                                    "2K",
                                    style:
                                        Theme.of(context).textTheme.displaySmall!.copyWith(
                                          fontSize: 14
                                        ),
                                  )
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 5, horizontal: 10),
                            decoration: BoxDecoration(
                                color: Theme.of(context).disabledColor,
                                borderRadius: BorderRadius.circular(16)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                SvgPicture.asset("assets/svg/arrow_down.svg", width: 18, height: 18,),
                                const SizedBox(
                                  width: 4,
                                ),
                                Text(
                                  "download".tr,
                                  style:
                                      Theme.of(context).textTheme.displaySmall!.copyWith(
                                          fontSize: 14
                                      ),
                                )
                              ],
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: Text.rich(
                      textAlign: TextAlign.start,
                      TextSpan(
                        children: [
                          TextSpan(
                            text: coursesController.courseDetails!.courseDescription, style: Theme.of(context).textTheme.bodySmall,),
                          // TextSpan(
                          //   text: "more".tr,
                          //   style: Theme.of(context).textTheme.displaySmall,
                          // ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18,),
                  const CustomTabBar(tabs: ["comments", "attachment"], children: [
                    LecturerCommentsWidget(),
                    LecturerAttachmentsWidget()
                  ],)
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}