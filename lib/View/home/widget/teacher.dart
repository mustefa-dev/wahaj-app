import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/CoursesController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/home/widget/course_statistics.dart';
import 'package:wahaj/View/teacher/teacherProfile.dart';
import 'package:wahaj/View/teacher/widget/teacherInfo.dart';
import 'package:wahaj/View/widget/custom/image.dart';

class TeacherWidget extends StatefulWidget {
  const TeacherWidget({super.key});

  @override
  State<TeacherWidget> createState() => _TeacherWidgetState();
}

class _TeacherWidgetState extends State<TeacherWidget> {
  final CoursesController coursesController = Get.find();
  final StudentsController studentsController = Get.find();

  Future? _courseFuture;

  getTopRatedCourses() async => await coursesController.topRatedCoursesList();

  @override
  void initState() {
    _courseFuture = getTopRatedCourses();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: _courseFuture,
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 15.0),
                child: CircularProgressIndicator.adaptive(),
              ),
            );
          } else if (snapshot.hasError) {
            print(snapshot.error);
            return const SizedBox();
          }

          return coursesController.courses.isEmpty
              ? const SizedBox()
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "ourTeacher".tr,
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context, rootNavigator: true)
                                  .pushNamed(
                                "/ourTeachersScreen",
                              );
                            },
                            child: Row(
                              children: [
                                Text(
                                  "viewAll".tr,
                                  style:
                                      Theme.of(context).textTheme.headlineSmall,
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                Transform.flip(
                                  flipX: (Get.locale!.languageCode == "en"),
                                  child:
                                      SvgPicture.asset("assets/svg/arrow.svg"),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        mainAxisSize: MainAxisSize.max,
                        children: coursesController.courses
                            .map((item) => TeacherInformationWidget(item: item))
                            .toList(),
                      ),
                    ),
                  ],
                );
        });
  }
}
