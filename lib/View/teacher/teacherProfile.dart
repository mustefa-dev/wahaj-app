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
import 'package:wahaj/View/widget/custom/noData.dart';

class TeacherProfile extends StatefulWidget {
  final String id;
  const TeacherProfile({super.key, required this.id});

  @override
  State<TeacherProfile> createState() => _TeacherProfileState();
}

class _TeacherProfileState extends State<TeacherProfile> {
  final CoursesController coursesController = Get.find();
  final StudentsController studentsController = Get.find();
  Future? _future;
  bool loading = false;

  getCoursesDetails() async =>
      await coursesController.courseWithDetails(widget.id).whenComplete(() {
        setState(() {});
      });

  @override
  void initState() {
    _future = getCoursesDetails();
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
                  subject: coursesController.courseDetails!.courseDescription,
                  stage: Get.locale!.languageCode == 'ar'
                      ? coursesController.courseDetails!.studentStageAR
                      : coursesController.courseDetails!.studentStageEN,
                  image: coursesController.courseDetails!.teacherImage,
                )),
      body: FutureBuilder(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator.adaptive());
          } else if (snapshot.hasError) {
            return const Padding(
              padding: EdgeInsets.only(top: 50.0),
              child: NoDataErrorException(),
            );
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          if (!studentsController.subscribed(widget.id)) {
                            showModalBottomSheet(
                              context: context,
                              backgroundColor: Colors.transparent,
                              builder: (context) => BackdropFilter(
                                  filter:
                                      ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                                  child: Container(
                                    height: 320,
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                        color: Theme.of(context).cardColor,
                                        borderRadius:
                                            const BorderRadius.vertical(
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
                                          color:
                                              Theme.of(context).disabledColor,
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
                                              const SizedBox(
                                                height: 50,
                                              )
                                            ],
                                          ),
                                        ),
                                        PrimaryButton(
                                            title: "viewSubscriptions",
                                            onTapFun: () {
                                              ////
                                              Navigator.of(context,
                                                      rootNavigator: true)
                                                  .pushNamed("/subscriptions");
                                            })
                                      ],
                                    ),
                                  )),
                            );
                          }
                        },
                        child: Container(
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 10),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(36),
                              border: Border.all(
                                  width: 1,
                                  color: Theme.of(context).disabledColor)),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                "assets/svg/${studentsController.subscribed(widget.id) ? 'checkmark' : 'key'}.svg",
                                color: Theme.of(context).primaryColor,
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              Text(
                                studentsController.subscribed(widget.id)
                                    ? "subscribedNow".tr
                                    : "subscribeWithTeacher".tr,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium!
                                    .copyWith(
                                        fontSize: 16,
                                        fontWeight: FontWeight.normal),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    loading
                        ? const CircularProgressIndicator.adaptive()
                        : GestureDetector(
                            onTap: () async {
                              setState(() {
                                loading = true;
                              });
                              coursesController
                                  .addCourseToFavorite(widget.id)
                                  .then((value) {
                                    setState(() {
                                      coursesController.courseDetails!.isFavored = value;
                                    });
                                  })
                                  .catchError((e) {})
                                  .whenComplete(() {
                                setState(() {
                                  loading = false;
                                });
                              });
                            },
                            child: Container(
                              alignment: Alignment.center,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 13, vertical: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: const Color(0xFF099997).withOpacity(0.1),
                              ),
                              child: SvgPicture.asset(
                                "assets/svg/${coursesController.courseDetails!.isFavored == "1" ? 'saved' : 'archive'}.svg",
                                width: 17,
                                height: 17,
                              ),
                            ),
                          ),
                  ],
                ),
                const SizedBox(
                  height: 16,
                ),
                CustomTabBar(
                  height: size.height * 0.6,
                  tabs: const ["lectures", "folders", "syllabic", "brief"],
                  children: [
                    LecturerExpandedTabBody(
                      subscribed: studentsController.subscribed(widget.id),
                    ),
                    const FileExpandedTabBody(),
                    const SyllabicWidget(),
                    const BriefAboutTeacher()
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
