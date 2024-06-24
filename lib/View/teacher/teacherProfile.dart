import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/CoursesController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/teacher/widget/appbar.dart';
import 'package:wahaj/View/teacher/widget/brief.dart';
import 'package:wahaj/View/teacher/widget/file_tab_body.dart';
import 'package:wahaj/View/teacher/widget/syllabic.dart';
import 'package:wahaj/View/teacher/widget/lecturer_tab_body.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/custom/customTabBar.dart';

class TeacherProfile extends StatefulWidget {
  final String? id;
  const TeacherProfile({super.key, this.id});

  @override
  State<TeacherProfile> createState() => _TeacherProfileState();
}

class _TeacherProfileState extends State<TeacherProfile> {
  final CoursesController coursesController = Get.find();
  final StudentsController studentsController = Get.find();
  bool loading = true;

  getCoursesDetails() async =>
      await coursesController.courseWithDetails(widget.id!).whenComplete(() {
        setState(() {
          loading = false;
        });
      });

  @override
  void initState() {
    Future.delayed(Duration.zero, () async {
      await getCoursesDetails();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(170), // Set this height
          child: coursesController.courseDetails == null
              ? const SizedBox()
              : TeacherProfileAppBar(
                  name: coursesController.courseDetails!.teacherName,
                  lectureNumber:
                      coursesController.courseDetails!.videoCount.toString(),
                  stage: Get.locale!.languageCode == 'ar' ? coursesController.courseDetails!.studentStageAR : coursesController.courseDetails!.studentStageEN,
            image: coursesController.courseDetails!.teacherImage,
                )),
      body: loading
          ? const Center(child: CircularProgressIndicator.adaptive())
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                children: [
                  if(!studentsController.subscribed(widget.id!)) GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.transparent,
                        builder: (context) => BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                            child: Container(
                              height: 320,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(32))),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.pop(context);
                                    },
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.close,
                                          color: Colors.black,
                                        ),
                                        const SizedBox(
                                          width: 8,
                                        ),
                                        Text(
                                          "specialDiscount".tr,
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall,
                                        )
                                      ],
                                    ),
                                  ),
                                  Divider(
                                    height: 8,
                                    color: Theme.of(context).disabledColor,
                                    thickness: 1,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 16.0),
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/announcement.png",
                                          width: 80,
                                          height: 80,
                                        ),
                                        Expanded(
                                            child: Text(
                                          "discountDesc".tr,
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall,
                                        )),
                                        const SizedBox(height: 50,)
                                      ],
                                    ),
                                  ),
                                  PrimaryButton(
                                      title: "viewSubscriptions", onTapFun: () {
                                        ////
                                        Navigator.of(context, rootNavigator: true).pushNamed("/subscriptions");
                                  })
                                ],
                              ),
                            )),
                      );
                    },
                    child: Container(
                      width: size.width,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 14),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(36),
                          border: Border.all(
                              width: 1,
                              color: Theme.of(context).disabledColor)),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset("assets/svg/key.svg"),
                          const SizedBox(
                            width: 8,
                          ),
                          Text(
                            "subscribeWithTeacher".tr,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  CustomTabBar(
                    height: size.height * 0.6,
                    tabs: const ["lectures", "folders", "syllabic", "brief"],
                    children: [
                      LecturerExpandedTabBody(subscribed: studentsController.subscribed(widget.id!),),
                      const FileExpandedTabBody(),
                      const SyllabicWidget(),
                      const BriefAboutTeacher()
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}