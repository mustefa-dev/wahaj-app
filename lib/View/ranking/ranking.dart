import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/image.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class StudentsRanking extends StatefulWidget {
  const StudentsRanking({super.key});

  @override
  State<StudentsRanking> createState() => _StudentsRankingState();
}

class _StudentsRankingState extends State<StudentsRanking> {
  final StudentsController studentsController = Get.find();
  Future? _future;
  List<Color> colors = [
    const Color(0xFFFFD9A0),
    const Color(0xFFB9B9B9),
    const Color(0xFFAF6D50),
    const Color(0xFF95DDDB),
  ];

  getRankList() async => await studentsController.topTenStudents();

  @override
  void initState() {
    _future = getRankList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const PreferredSize(
          preferredSize: Size.fromHeight(50),
          child: CustomAppBar(
            title: 'studentRank',
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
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
                  return studentsController.ranking.isEmpty ? const NoDataErrorException() : Column(
                      children: studentsController.ranking
                          .map((item) => Stack(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 20, horizontal: 12),
                                    margin: const EdgeInsets.only(bottom: 10),
                                    decoration: BoxDecoration(
                                        border: (studentsController.ranking
                                                    .indexOf(item) >
                                                3)
                                            ? Border.all(
                                                width: 1,
                                                color: Colors.grey.shade300)
                                            : null,
                                        borderRadius: BorderRadius.circular(16),
                                        gradient: (studentsController.ranking
                                                    .indexOf(item) <
                                                4)
                                            ? LinearGradient(colors: [
                                                colors[studentsController
                                                        .ranking
                                                        .indexOf(item)]
                                                    .withOpacity(0.7),
                                                Colors.white
                                              ])
                                            : null),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            const SizedBox(
                                              width: 28,
                                            ),
                                            ImageWidget(
                                              width: 50,
                                              height: 50,
                                              image: item.studentImage,
                                              shape: BoxShape.circle,
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Text(item.name),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              item.points,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall!
                                                  .copyWith(
                                                    fontSize: 14,
                                                  ),
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Text(
                                              'points'.tr,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall!
                                                  .copyWith(fontSize: 12),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                  Container(
                                    width: 42,
                                    height: 32,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        gradient: LinearGradient(colors: [
                                          (studentsController.ranking
                                                      .indexOf(item) <
                                                  4)
                                              ? colors[studentsController
                                                  .ranking
                                                  .indexOf(item)]
                                              : Colors.grey.shade400,
                                          Colors.white
                                        ]),
                                        borderRadius: BorderRadius.only(
                                          topLeft:
                                              Get.locale!.languageCode == 'en'
                                                  ? const Radius.circular(8)
                                                  : const Radius.circular(15),
                                          topRight:
                                              Get.locale!.languageCode == 'ar'
                                                  ? const Radius.circular(8)
                                                  : const Radius.circular(15),
                                          bottomRight: const Radius.circular(8),
                                          bottomLeft: const Radius.circular(8),
                                        )),
                                    child: Text(
                                      (studentsController.ranking
                                                  .indexOf(item) +
                                              1)
                                          .toString(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge!
                                          .copyWith(
                                              fontWeight: FontWeight.bold),
                                    ),
                                  )
                                ],
                              ))
                          .toList());
                }),
          ),
        ));
  }
}
