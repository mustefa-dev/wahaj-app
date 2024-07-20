import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/Controller/SubjectController.dart';
import 'package:wahaj/View/teacher/widget/teacherInfo.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class OurTeachersScreen extends StatefulWidget {
  const OurTeachersScreen({super.key});

  @override
  State<OurTeachersScreen> createState() => _OurTeachersScreenState();
}

class _OurTeachersScreenState extends State<OurTeachersScreen> {
  final SubjectController subjectController = Get.find();
  final StudentsController studentsController = Get.find();
  Future? _future;

  getSubjects() async => await subjectController.getSubjectsList();

  @override
  void initState() {
    _future = getSubjects();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const PreferredSize(
          preferredSize: Size.fromHeight(50),
          child: CustomAppBar(
            title: "ourTeacher",
          ),
        ),
        body: SafeArea(
          child: FutureBuilder(
              future: _future,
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
                  return const NoDataErrorException();
                }
                return subjectController.subjects.isEmpty
                    ? const NoDataErrorException()
                    : SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: subjectController.subjects
                                .where((element) => element.courses.isNotEmpty)
                                .map((subject) => Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(
                                              right: Get.locale!.languageCode == 'ar' ? 16 : 0,
                                              left: Get.locale!.languageCode == 'en' ? 16 : 0,
                                              top: 16,
                                              bottom: 8),
                                          child: Text(
                                            Get.locale!.languageCode == 'ar'
                                                ? subject.nameAR
                                                : subject.nameEN,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall,
                                          ),
                                        ),
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: subject.courses
                                                .map((item) => TeacherInformationWidget(item: item, topRated: false,))
                                                .toList(),
                                          ),
                                        ),
                                      ],
                                    ))
                                .toList(),
                          ),
                        ),
                      );
              }),
        ));
  }
}
