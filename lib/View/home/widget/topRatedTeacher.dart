import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/BundlesController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/teacher/widget/teacherInfo.dart';
import 'package:wahaj/View/widget/shimmer/shimmerWidgets.dart';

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

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "highRatedTeachers".tr,
            style: Theme.of(context).textTheme.displayMedium,
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context, rootNavigator: true).pushNamed(
                "/ourTeachersScreen",
              );
            },
            child: Row(
              children: [
                Text(
                  "viewAll".tr,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(width: 4),
                Transform.flip(
                  flipX: (Get.locale!.languageCode == "en"),
                  child: SvgPicture.asset("assets/svg/arrow.svg"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerCards() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(3, (_) => const ShimmerBundleCard()),
      ),
    );
  }

  Widget _buildPlaceholderCards() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          3,
          (_) => Opacity(
            opacity: 0.4,
            child: const ShimmerBundleCard(showShimmer: false),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _bundleFuture,
      builder: (ctx, snapshot) {
        // Loading state - show shimmer
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Column(
            children: [
              _buildHeader(context),
              _buildShimmerCards(),
            ],
          );
        }

        // Error state - show placeholder
        if (snapshot.hasError) {
          return Column(
            children: [
              _buildHeader(context),
              _buildPlaceholderCards(),
            ],
          );
        }

        // Empty state - show placeholder
        if (bundlesController.bundles.isEmpty) {
          return Column(
            children: [
              _buildHeader(context),
              _buildPlaceholderCards(),
            ],
          );
        }

        // Data loaded - show actual content
        return Column(
          children: [
            _buildHeader(context),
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
      },
    );
  }
}
