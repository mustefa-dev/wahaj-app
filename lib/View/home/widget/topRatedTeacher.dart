import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/BundlesController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/teacher/widget/teacherInfo.dart';

class TopRatedTeacherWidget extends StatefulWidget {
  const TopRatedTeacherWidget({super.key});

  @override
  State<TopRatedTeacherWidget> createState() => _TopRatedTeacherWidgetState();
}

class _TopRatedTeacherWidgetState extends State<TopRatedTeacherWidget> {
  final BundlesController bundlesController = Get.find();
  final StudentsController studentsController = Get.find();

  Future? _bundleFuture;

  getTopRatedBundles() async => await bundlesController.topRatedBundlesList();

  @override
  void initState() {
    _bundleFuture = getTopRatedBundles();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: _bundleFuture,
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 15.0),
                child: CircularProgressIndicator.adaptive(),
              ),
            );
          } else if (snapshot.hasError) {
            return const SizedBox();
          }

          return bundlesController.bundles.isEmpty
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
                            "focusedReview".tr,
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context, rootNavigator: true)
                                  .pushNamed(
                                "/focusedReviewTeachers",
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
                        children: bundlesController.bundles
                            .map((item) => TeacherInformationWidget(
                                  item: item,
                                  topRated: true,
                                ))
                            .toList(),
                      ),
                    ),
                  ],
                );
        });
  }
}
