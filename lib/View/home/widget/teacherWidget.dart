import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/CoursesController.dart';
import 'package:wahaj/View/home/widget/course_statistics.dart';
import 'package:wahaj/models/Course.dart';

class TeacherWidget extends StatefulWidget {
  final Course item;
  const TeacherWidget({super.key, required this.item});

  @override
  State<TeacherWidget> createState() => _TeacherWidgetState();
}

class _TeacherWidgetState extends State<TeacherWidget> {
  final CoursesController coursesController = Get.find();
  Future? _courseFuture;

  getTopRatedCourses() async => await coursesController.topRatedCoursesList();


  @override
  void initState() {
    _courseFuture = getTopRatedCourses();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context, rootNavigator: true)
            .pushNamed("/teacher", arguments: {'id': widget.item.id});
      },
      child: Container(
        width: 247,
        margin: const EdgeInsets.only(left: 16),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            border: Border.all(width: 1, color: const Color(0xFFF4F4F4))),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Teacher image
                  Container(
                      width: 235.603,
                      height: 157.029,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(32),
                          image: DecorationImage(
                              image: NetworkImage(widget.item.teacherImage),
                              alignment: Alignment.center,
                              fit: BoxFit.fill)),
                      child: const SizedBox()),

                  // Teacher information
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, bottom: 18),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("lectureTeacher".tr,
                                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                  fontSize: 11
                                )),
                            Text(widget.item.teacherName,
                                style: Theme.of(context).textTheme.displaySmall!.copyWith(
                                    fontSize: 11
                                ))
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 8),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(32),
                              color: const Color.fromRGBO(253, 138, 2, 0.08)),
                          child: Text(
                            Get.locale!.languageCode == "ar" ? widget.item.subjectNameAR : widget.item.subjectNameEN,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                              fontSize: 10
                            ),
                          ),
                        )
                      ],
                    ),
                  ),

                  // Lecture information
                  CourseStatistics(
                    favoriteCount: widget.item.favoriteCount,
                    duration: widget.item.duration,
                    lastUpdateDate: widget.item.lastUpdateDate,
                  ),

                  // Subscribe Button
                  Container(
                    alignment: Alignment.center,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    margin: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                            width: 1, color: Theme.of(context).primaryColor)),
                    child: Text(
                      "subscribe".tr,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  )
                ],
              ),
            ),

            // Highest rate container
            Positioned(
              top: 0,
              left: 0,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
                decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onError,
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(32),
                        bottomRight: Radius.circular(32))),
                child: Text(
                  "higherRate".tr,
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge!
                      .copyWith(fontSize: 10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
