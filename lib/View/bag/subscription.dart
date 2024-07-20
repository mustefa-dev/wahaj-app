import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/Controller/SubjectController.dart';
import 'package:wahaj/Models/Subject.dart';
import 'package:wahaj/View/teacher/teacherProfile.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/image.dart';
import 'package:wahaj/View/widget/custom/noData.dart';
import 'package:wahaj/View/widget/custom/subjectSelectField.dart';

class BagSubscriptions extends StatefulWidget {
  const BagSubscriptions({super.key});

  @override
  State<BagSubscriptions> createState() => _BagSubscriptionsState();
}

class _BagSubscriptionsState extends State<BagSubscriptions> {
  final StudentsController studentsController = Get.find();
  final SubjectController subjectController = Get.find();
  TextEditingController controller = TextEditingController();
  Future? _future;
  Subject? selected;

  getSubjectList() async =>
      await subjectController.getSubjectsList().then((value) {
        setState(() {
          selected = subjectController.subjects[0];
        });
      });

  getCourseList(int? id) async => await studentsController.myCourses(id!);

  @override
  void initState() {
    _future = getSubjectList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: CustomAppBar(
          title: "bag".tr,
        ),
      ),
      body: FutureBuilder(
          future: _future,
          builder: (ctx, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator.adaptive(),
              );
            } else if (snapshot.hasError) {
              print(snapshot.error);
              return const NoDataErrorException();
            }
            return SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(vertical: 16, horizontal: 12.0),
              child: Column(children: [
                SubjectSelectListField(
                  selected: selected,
                  list: subjectController.subjects,
                  onChange: (value) {
                    setState(() {
                      selected = value;
                    });
                  },
                ),
                FutureBuilder(
                    future: getCourseList(selected!.id),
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
                      return studentsController.course.isEmpty
                          ? const NoDataErrorException()
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${"articleReviews".tr} ${Get.locale!.languageCode}" ==
                                          'ar'
                                      ? selected!.nameAR
                                      : selected!.nameEN,
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                                const SizedBox(
                                  height: 12,
                                ),
                                ...studentsController.course.map((e) =>
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.push(context, MaterialPageRoute(builder: (builder) => TeacherProfile(id: e.id)));
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
                                        margin:
                                            const EdgeInsets.only(bottom: 14),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            border: Border.all(
                                                width: 1,
                                                color: Colors.grey.shade300)),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Row(
                                                children: [
                                                  ImageWidget(
                                                    width: 50,
                                                    height: 50,
                                                    shape: BoxShape.circle,
                                                    image: e.teacherImage,
                                                    fit: BoxFit.cover,
                                                    alignment: Alignment.centerLeft,
                                                  ),
                                                  const SizedBox(
                                                    width: 12,
                                                  ),
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          e.teacherName,
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .displaySmall,
                                                        ),
                                                        Text(
                                                          e.title,
                                                          style:
                                                          Theme.of(context)
                                                              .textTheme
                                                              .bodySmall,
                                                        ),
                                                        Text.rich(
                                                          textAlign:
                                                              TextAlign.start,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          maxLines: 2,
                                                          TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                  text:
                                                                      "subject"
                                                                          .tr,
                                                                  style: Theme.of(
                                                                          context)
                                                                      .textTheme
                                                                      .bodySmall),
                                                              TextSpan(
                                                                  text:
                                                                      " : ${Get.locale!.languageCode == "ar" ? e.subjectNameAR : e.subjectNameEN}",
                                                                  style: Theme.of(
                                                                          context)
                                                                      .textTheme
                                                                      .headlineSmall),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            // Container(
                                            //   alignment: Alignment.center,
                                            //   padding: const EdgeInsets.symmetric(
                                            //       horizontal: 10, vertical: 4),
                                            //   margin: const EdgeInsets.symmetric(
                                            //       vertical: 16),
                                            //   decoration: BoxDecoration(
                                            //       borderRadius:
                                            //       BorderRadius.circular(18),
                                            //       border: Border.all(
                                            //           width: 1,
                                            //           color: Theme.of(context)
                                            //               .primaryColor)),
                                            //   child: Text(
                                            //     "subscribe".tr,
                                            //     style: Theme.of(context)
                                            //         .textTheme
                                            //         .headlineSmall!
                                            //         .copyWith(
                                            //         fontWeight:
                                            //         FontWeight.normal),
                                            //   ),
                                            // )
                                          ],
                                        ),
                                      ),
                                    )),
                              ],
                            );
                    }),
              ]),
            );
          }),
    );
  }
}
