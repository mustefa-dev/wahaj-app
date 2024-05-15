import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/Controller/SubjectController.dart';
import 'package:wahaj/Models/Subject.dart';
import 'package:wahaj/View/reviews/reviews.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/subjectSelectField.dart';

class ReviewsCoursesScreen extends StatefulWidget {
  const ReviewsCoursesScreen({super.key});

  @override
  State<ReviewsCoursesScreen> createState() => _ReviewsCoursesScreenState();
}

class _ReviewsCoursesScreenState extends State<ReviewsCoursesScreen> {
  final StudentsController studentsController = Get.find();
  final SubjectController subjectController = Get.find();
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
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: CustomAppBar(title: 'myReviews'),
      ),
      body: FutureBuilder(
        future: _future,
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          } else if (snapshot.hasError) {
            return Text(snapshot.error!.toString());
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: Column(
              children: [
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
                        return Center(
                          child: Text(
                            snapshot.error.toString(),
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        );
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${"articleReviews".tr} ${Get.locale!.languageCode}" ==
                                    'ar'
                                ? selected!.nameAR
                                : selected!.nameEN,
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          ...List.generate(
                              3,
                              (index) => GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (builder) =>
                                                  ReviewScreen(
                                                      id: selected!.id)));
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      margin: const EdgeInsets.only(bottom: 14),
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
                                                CircleAvatar(
                                                  radius: 25,
                                                  child: Image.asset(
                                                      "assets/images/avatar.png"),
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
                                                        "احمد علي محمد",
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .displaySmall,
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
                                                                text: "subject"
                                                                    .tr,
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .bodySmall),
                                                            TextSpan(
                                                                text:
                                                                    " : ${Get.locale!.languageCode == "ar" ? selected!.nameAR : selected!.nameEN}",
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
                                          Container(
                                            alignment: Alignment.center,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 4),
                                            margin: const EdgeInsets.symmetric(
                                                vertical: 16),
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(18),
                                                border: Border.all(
                                                    width: 1,
                                                    color: Theme.of(context)
                                                        .primaryColor)),
                                            child: Text(
                                              "subscribe".tr,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headlineSmall!
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.normal),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ))
                        ],
                      );
                    }),
              ],
            ),
          );
        },
      ),
    );
  }
}
