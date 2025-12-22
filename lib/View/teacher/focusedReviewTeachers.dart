import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/BundlesController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/teacher/widget/teacherInfo.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class FocusedReviewTeacher extends StatefulWidget {
  const FocusedReviewTeacher({super.key});

  @override
  State<FocusedReviewTeacher> createState() => _FocusedReviewTeacherState();
}

class _FocusedReviewTeacherState extends State<FocusedReviewTeacher> {
  final BundlesController bundlesController = Get.find();
  final StudentsController studentsController = Get.find();

  Future? _future;

  Future getTopRatedBundles() async {
    return await bundlesController.topRatedBundlesList();
  }

  @override
  void initState() {
    super.initState();
    _future = getTopRatedBundles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: CustomAppBar(
          title: "focusedReview".tr,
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
              debugPrint(snapshot.error.toString());
              return const NoDataErrorException();
            }

            if (bundlesController.bundles.isEmpty) {
              return const NoDataErrorException();
            }

            return SingleChildScrollView(
              child: Align(
                alignment: Alignment.center,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: bundlesController.bundles.map((bundle) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 8.0,
                      ),
                      child: TeacherInformationWidget(
                        item: bundle,
                        topRated: true,
                      ),
                    );
                  }).toList(),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
