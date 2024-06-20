import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/widget/appbars/appbarNoBG.dart';
import 'package:wahaj/View/widget/custom/image.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class TopThreeStudentWidget extends StatefulWidget {
  const TopThreeStudentWidget({super.key});

  @override
  State<TopThreeStudentWidget> createState() => _TopThreeStudentWidgetState();
}

class _TopThreeStudentWidgetState extends State<TopThreeStudentWidget> {
  final StudentsController studentsController = Get.find();
  Future? _future;

  getThreeStudent() async => studentsController.topThreeStudents();

  @override
  void initState() {
    _future = getThreeStudent();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return FutureBuilder(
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
            return const Padding(
              padding: EdgeInsets.only(top: 150.0),
              child: NoDataErrorException(),
            );
          }
          return studentsController.topThree.isEmpty ? const Padding(
            padding: EdgeInsets.only(top: 150.0),
            child: NoDataErrorException(),
          ) : Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                top: 0,
                child: CustomAppBarWithNoBackground(
                  title: 'information',
                  trailing: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.white.withOpacity(0.17),
                    ),
                    child: Row(
                      children: [
                        Text(
                          '3',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(color: Colors.white),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5.0),
                          child: Text(
                            'points'.tr,
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(color:  Colors.white),
                          ),
                        ),
                        SvgPicture.asset("assets/svg/gold.svg")
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: size.width > 415 ? 110 : 70,
                right: 12,
                left: 12,
                child: Container(
                  width: size.width,
                  height: 320,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(32),
                      color: const Color(0xFFFFE7C7),
                      image: const DecorationImage(
                          image: AssetImage("assets/images/sun_rays.png"))),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child: Text(
                          "topWeek".tr,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.displayMedium!.copyWith(
                            color: Theme.of(context).brightness == Brightness.light ? const Color(0xFF27272A) : Colors.black
                          ),
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: studentsController.topThree.sublist(0, 3)
                            .map((student) => Expanded(
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: studentsController.topThree
                                                    .indexOf(student) ==
                                                1
                                            ? 0
                                            : 20,
                                      ),
                                      ImageWidget(
                                        image: student.image,
                                        width: 50,
                                        height: 50,
                                        shape: BoxShape.circle,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical:  4.0),
                                        child: SizedBox(
                                          height: 40,
                                          child: Text(
                                            student.name,
                                            textAlign: TextAlign.center,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall!.copyWith(
                                                color: Theme.of(context).brightness == Brightness.light ? const Color(0xFF27272A) : Colors.black
                                            ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14, vertical: 3),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(24),
                                            color: Theme.of(context).brightness == Brightness.light ? Theme.of(context).cardColor : Colors.white),

                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            SvgPicture.asset(
                                                "assets/svg/${student.cup}.svg"),
                                            const SizedBox(
                                              width: 10,
                                            ),
                                            Text(
                                              student.ibPoints,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall!.copyWith(
                                                  color: Theme.of(context).brightness == Brightness.light ? const Color(0xFF27272A) : Colors.black
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ))
                            .toList(),
                      ),
                      Stack(
                        children: [
                          Image.asset("assets/images/colm.png"),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            left: 0,
                            child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: studentsController.topThree.sublist(0, 3)
                                    .map((e) => SvgPicture.asset(
                                        "assets/svg/${e.degree}.svg"))
                                    .toList()),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          );
        });
  }
}
