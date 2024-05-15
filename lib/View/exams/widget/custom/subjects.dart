import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentExamController.dart';
import 'package:wahaj/Controller/SubjectController.dart';

class ExamSubjectList extends StatefulWidget {
  const ExamSubjectList({super.key});

  @override
  State<ExamSubjectList> createState() => _ExamSubjectListState();
}

class _ExamSubjectListState extends State<ExamSubjectList> {
  final StudentExamController studentExamController = Get.find();
  final SubjectController subjectController = Get.find();
  Future? _subject;

  List<Color> colors = [
    const Color(0xFFE6624E),
    const Color(0xFF99B6FF),
    const Color(0xFF6ECED5),
    const Color(0xFFFBBD67),
  ];

  getSubjects() async => await subjectController.getSubjectsList();

  @override
  void initState() {
    _subject = getSubjects();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return FutureBuilder(
        future: _subject,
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
          return subjectController.subjects.isEmpty ? const SizedBox() : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 15.0, bottom: 10),
                child: Text(
                  "subjects".tr,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ),
              SizedBox(
                height: ( size.width > 576 ? 156 : 200) * 2 + 16,
                child: GridView.count(
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 10,
                    crossAxisCount: 2,
                    childAspectRatio: 190 / ( size.width > 576 ? 156 : 200),
                    children: subjectController.subjects.map((e) => GestureDetector(
                      onTap: () {
                        studentExamController.subjectID = e.id;
                        Navigator.of(context, rootNavigator: true)
                            .pushNamed("/subjectExamResult");
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
                        decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(34),
                            border: Border.all(
                                width: 1,
                                color:
                                Theme.of(context).disabledColor)),
                        child: Column(
                          children: [
                            Container(
                              width: 68,
                              height: 68,
                              margin:
                              const EdgeInsets.only(bottom: 12),
                              decoration: BoxDecoration(
                                  borderRadius:
                                  BorderRadius.circular(26),
                                  color: colors[Random().nextInt(4)],
                                  image: const DecorationImage(
                                      image: AssetImage(
                                          "assets/images/subject-vector.png"),
                                      alignment:
                                      Alignment.bottomRight)),
                              child: SvgPicture.asset(
                                "assets/svg/test2.svg",
                                width: 20,
                                height: 20,
                                fit: BoxFit.scaleDown,
                                color: Colors.white,
                              ),
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      Get.locale!.languageCode == 'ar' ? e.nameAR : e.nameEN,
                                      maxLines: 2,
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall!
                                          .copyWith(fontSize: 12),
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Text(
                                    "${e.courses.length} ${"chapters".tr}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall!
                                        .copyWith(fontSize: 12),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    )).toList()
                ),
              )
            ],
          );
        });
  }
}
