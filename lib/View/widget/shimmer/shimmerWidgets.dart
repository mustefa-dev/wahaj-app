import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

/// Base shimmer wrapper that applies shimmer effect to children
class ShimmerWrapper extends StatelessWidget {
  final Widget child;
  final bool isLoading;

  const ShimmerWrapper({
    super.key,
    required this.child,
    this.isLoading = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!isLoading) return child;

    return Shimmer.fromColors(
      baseColor: Theme.of(context).brightness == Brightness.light
          ? Colors.grey.shade300
          : Colors.grey.shade700,
      highlightColor: Theme.of(context).brightness == Brightness.light
          ? Colors.grey.shade100
          : Colors.grey.shade600,
      child: child,
    );
  }
}

/// Shimmer box placeholder
class ShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final double radius;
  final BoxShape shape;

  const ShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.radius = 8,
    this.shape = BoxShape.rectangle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: shape,
        borderRadius: shape == BoxShape.rectangle
            ? BorderRadius.circular(radius)
            : null,
      ),
    );
  }
}

/// Shimmer card matching TeacherInformationWidget / Bundle card layout
class ShimmerBundleCard extends StatelessWidget {
  final bool showShimmer;

  const ShimmerBundleCard({super.key, this.showShimmer = true});

  @override
  Widget build(BuildContext context) {
    Widget content = Container(
      width: 247,
      margin: EdgeInsets.only(
        left: Get.locale!.languageCode == 'en' ? 16 : 0,
        right: Get.locale!.languageCode == 'ar' ? 16 : 0,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          width: 1,
          color: Theme.of(context).brightness == Brightness.light
              ? const Color(0xFFF4F4F4)
              : Colors.grey.shade700,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Image placeholder
            const ShimmerBox(
              width: 235.603,
              height: 157.029,
              radius: 30,
            ),

            // Teacher info placeholder
            Padding(
              padding: const EdgeInsets.only(top: 10.0, bottom: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ShimmerBox(
                          width: 80,
                          height: 12,
                          radius: 4,
                        ),
                        const SizedBox(height: 4),
                        ShimmerBox(
                          width: 100,
                          height: 14,
                          radius: 4,
                        ),
                      ],
                    ),
                  ),
                  ShimmerBox(
                    width: 60,
                    height: 24,
                    radius: 12,
                  ),
                ],
              ),
            ),

            // Statistics placeholder
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatPlaceholder(),
                _buildStatPlaceholder(),
                _buildStatPlaceholder(),
              ],
            ),

            // Button placeholder
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: ShimmerBox(
                width: double.infinity,
                height: 36,
                radius: 18,
              ),
            ),
          ],
        ),
      ),
    );

    if (showShimmer) {
      return ShimmerWrapper(child: content);
    }
    return content;
  }

  Widget _buildStatPlaceholder() {
    return Column(
      children: [
        ShimmerBox(width: 20, height: 20, radius: 4),
        const SizedBox(height: 4),
        ShimmerBox(width: 40, height: 10, radius: 4),
      ],
    );
  }
}

/// Shimmer for subject tabs
class ShimmerSubjectTabs extends StatelessWidget {
  final bool showShimmer;
  final int count;

  const ShimmerSubjectTabs({
    super.key,
    this.showShimmer = true,
    this.count = 4,
  });

  @override
  Widget build(BuildContext context) {
    Widget content = Container(
      width: MediaQuery.of(context).size.width,
      height: 50,
      margin: EdgeInsets.only(
        left: Get.locale!.languageCode == "en" ? 15 : 0,
        right: Get.locale!.languageCode == "ar" ? 15 : 0,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.light
            ? Theme.of(context).disabledColor
            : Theme.of(context).cardColor,
        borderRadius: BorderRadius.horizontal(
          left: Get.locale!.languageCode == "en"
              ? const Radius.circular(20)
              : Radius.zero,
          right: Get.locale!.languageCode == "ar"
              ? const Radius.circular(20)
              : Radius.zero,
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: List.generate(
            count,
            (index) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              margin: const EdgeInsets.only(right: 10),
              child: Row(
                children: [
                  ShimmerBox(width: 15, height: 15, radius: 4),
                  const SizedBox(width: 5),
                  ShimmerBox(width: 60, height: 14, radius: 4),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (showShimmer) {
      return ShimmerWrapper(child: content);
    }
    return content;
  }
}

/// Shimmer for OAPs banner carousel
class ShimmerBannerCarousel extends StatelessWidget {
  final bool showShimmer;

  const ShimmerBannerCarousel({super.key, this.showShimmer = true});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    double imageWidth = size.width > 600
        ? 280
        : size.width > 415
            ? 210
            : 200;

    Widget content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ShimmerBox(
        width: size.width * 0.85,
        height: imageWidth,
        radius: 12,
      ),
    );

    if (showShimmer) {
      return ShimmerWrapper(child: content);
    }
    return content;
  }
}

/// Shimmer for blog card
class ShimmerBlogCard extends StatelessWidget {
  final bool showShimmer;

  const ShimmerBlogCard({super.key, this.showShimmer = true});

  @override
  Widget build(BuildContext context) {
    Widget content = Container(
      width: 247,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      margin: EdgeInsets.only(
        left: Get.locale!.languageCode == 'en' ? 16 : 0,
        right: Get.locale!.languageCode == 'ar' ? 16 : 0,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          width: 1,
          color: Theme.of(context).brightness == Brightness.light
              ? const Color(0xFFF4F4F4)
              : Colors.grey.shade700,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Image placeholder
          const ShimmerBox(
            width: 235.603,
            height: 157.029,
            radius: 30,
          ),

          // Title placeholder
          Padding(
            padding: const EdgeInsets.only(top: 10.0, bottom: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ShimmerBox(width: 120, height: 16, radius: 4),
                ),
                ShimmerBox(width: 60, height: 24, radius: 16),
              ],
            ),
          ),

          // Button placeholder
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ShimmerBox(
              width: double.infinity,
              height: 36,
              radius: 18,
            ),
          ),
        ],
      ),
    );

    if (showShimmer) {
      return ShimmerWrapper(child: content);
    }
    return content;
  }
}

/// Placeholder section header with title and "View All"
class ShimmerSectionHeader extends StatelessWidget {
  final bool showShimmer;

  const ShimmerSectionHeader({super.key, this.showShimmer = true});

  @override
  Widget build(BuildContext context) {
    Widget content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ShimmerBox(width: 120, height: 20, radius: 4),
          Row(
            children: [
              ShimmerBox(width: 60, height: 14, radius: 4),
              const SizedBox(width: 4),
              ShimmerBox(width: 16, height: 16, radius: 4),
            ],
          ),
        ],
      ),
    );

    if (showShimmer) {
      return ShimmerWrapper(child: content);
    }
    return content;
  }
}

/// No data placeholder with same card layout
class NoDataPlaceholder extends StatelessWidget {
  final String message;
  final int cardCount;
  final Widget Function() cardBuilder;

  const NoDataPlaceholder({
    super.key,
    required this.message,
    this.cardCount = 2,
    required this.cardBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(cardCount, (_) => Opacity(
              opacity: 0.5,
              child: cardBuilder(),
            )),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Text(
            message,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }
}
