import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/BundlesController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/Models/BundleMobileDetail.dart';
import 'package:wahaj/View/bundle/widget/bundleDetailAppBar.dart';
import 'package:wahaj/View/bundle/widget/paymentOptionsModal.dart';
import 'package:wahaj/View/lecturer/lecturerPage.dart';
import 'package:wahaj/View/widget/custom/customTabBar.dart';
import 'package:wahaj/View/widget/custom/noData.dart';
import 'package:wahaj/View/widget/custom/record.dart';

class BundleDetailPage extends StatefulWidget {
  final String bundleId;
  const BundleDetailPage({super.key, required this.bundleId});

  @override
  State<BundleDetailPage> createState() => _BundleDetailPageState();
}

class _BundleDetailPageState extends State<BundleDetailPage> {
  final BundlesController bundlesController = Get.find();
  final StudentsController studentsController = Get.find();
  bool favoriteLoading = false;

  @override
  void initState() {
    super.initState();
    bundlesController.fetchMobileDetail(widget.bundleId);
  }

  @override
  void dispose() {
    bundlesController.clearMobileDetail();
    super.dispose();
  }

  String get locale => Get.locale?.languageCode ?? 'ar';

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(170),
        child: GetBuilder<BundlesController>(
          builder: (controller) {
            if (controller.mobileDetail == null) {
              return Container(
                height: 170,
                decoration: const BoxDecoration(
                  color: Color(0xFF0A9997),
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
                ),
              );
            }
            final detail = controller.mobileDetail!;
            final teacher = detail.teachers.isNotEmpty ? detail.teachers.first : null;
            return BundleDetailAppBar(
              name: teacher?.fullName ?? detail.getTitle(locale),
              subject: detail.getSubjectName(locale),
              stage: detail.getStageName(locale),
              image: teacher?.imageUrl,
            );
          },
        ),
      ),
      body: GetBuilder<BundlesController>(
        builder: (controller) {
          if (controller.isLoadingMobileDetail) {
            return const Center(child: CircularProgressIndicator.adaptive());
          }

          if (controller.mobileDetailError != null || controller.mobileDetail == null) {
            return const Padding(
              padding: EdgeInsets.only(top: 50.0),
              child: NoDataErrorException(),
            );
          }

          final detail = controller.mobileDetail!;
          final bool hasAccess = detail.hasAccess;

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Subscribe/Favorite Row
                _buildSubscribeRow(detail, hasAccess),
                const SizedBox(height: 16),

                // Stats Row
                _buildStatsRow(detail),
                const SizedBox(height: 16),

                // Tab Bar with 4 tabs
                CustomTabBar(
                  height: size.height * 0.6,
                  tabs: const ["lectures", "folders", "syllabic", "brief"],
                  children: [
                    _buildLecturesTab(detail, hasAccess),
                    _buildFilesTab(detail, hasAccess),
                    _buildSyllabusTab(detail),
                    _buildBriefTab(detail),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSubscribeRow(BundleMobileDetail detail, bool hasAccess) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              if (!hasAccess) {
                _showPaymentOptions(detail);
              }
            },
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(36),
                color: hasAccess ? Colors.green.withOpacity(0.1) : null,
                border: Border.all(
                  width: 1,
                  color: hasAccess ? Colors.green : Theme.of(context).disabledColor,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    "assets/svg/${hasAccess ? 'checkmark' : 'key'}.svg",
                    color: hasAccess ? Colors.green : Theme.of(context).primaryColor,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    hasAccess ? "subscribedNow".tr : "subscribeWithTeacher".tr,
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                      color: hasAccess ? Colors.green : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        favoriteLoading
            ? const SizedBox(
                width: 44,
                height: 44,
                child: Center(child: CircularProgressIndicator.adaptive()),
              )
            : GestureDetector(
                onTap: _toggleFavorite,
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: const Color(0xFF099997).withOpacity(0.1),
                  ),
                  child: SvgPicture.asset(
                    "assets/svg/${detail.isFavorited ? 'saved' : 'archive'}.svg",
                    width: 17,
                    height: 17,
                  ),
                ),
              ),
      ],
    );
  }

  Widget _buildStatsRow(BundleMobileDetail detail) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // Rating
          if (detail.rating > 0)
            _buildStatItem(
              icon: "assets/svg/crown.svg",
              label: "higherRate".tr,
              value: detail.rating.toStringAsFixed(1),
            ),
          // Videos Count
          _buildStatItem(
            icon: "assets/svg/teacher.svg",
            label: "lectureNumber".tr,
            value: "${detail.totalVideos}",
          ),
          // Duration
          if (detail.formattedDuration.isNotEmpty)
            _buildStatItem(
              icon: "assets/svg/clock.svg",
              label: "duration".tr,
              value: detail.formattedDuration,
            ),
        ],
      ),
    );
  }

  Widget _buildStatItem({required String icon, required String label, required String value}) {
    return Column(
      children: [
        Row(
          children: [
            SvgPicture.asset(
              icon,
              width: 18,
              height: 18,
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(width: 6),
            Text(
              value,
              style: Theme.of(context).textTheme.displaySmall!.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildLecturesTab(BundleMobileDetail detail, bool hasAccess) {
    if (detail.chapters.isEmpty) {
      return const NoDataErrorException();
    }

    final platform = Theme.of(context).platform;

    return SingleChildScrollView(
      child: Column(
        children: [
          // Chapters with videos
          ...detail.chapters.map((chapter) => TabRecord(
            checkEnable: true,
            subscribed: hasAccess,
            title: "${"chapter".tr} ${chapter.sortOrder}",
            description: chapter.getName(locale),
            children: [
              ...chapter.videos.map((video) => _buildVideoItem(video, hasAccess, platform)),
            ],
          )),
          const SizedBox(height: 150),
        ],
      ),
    );
  }

  Widget _buildVideoItem(BundleVideoMobile video, bool hasAccess, TargetPlatform platform) {
    final bool canPlay = video.isFree || hasAccess;
    final bool isFree = video.isFree;

    return GestureDetector(
      onTap: () {
        if (canPlay && video.videoUrl.isNotEmpty) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (builder) => LecturerPage(
                id: video.id,
                platform: platform,
              ),
            ),
          );
        } else if (!canPlay) {
          _showSubscribePrompt();
        }
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: isFree ? const Color(0xFFFFD396).withOpacity(0.3) : Theme.of(context).cardColor,
          border: Border.all(
            width: 1,
            color: isFree ? const Color(0xFFFD8A02) : Colors.grey.shade300,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(20)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 35,
                    height: 35,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        width: 1.2,
                        color: isFree
                            ? const Color(0xFFFD8A02)
                            : (canPlay ? Theme.of(context).primaryColor : Colors.grey),
                      ),
                    ),
                    child: SvgPicture.asset(
                      "assets/svg/${canPlay ? 'play' : 'lock'}.svg",
                      color: isFree
                          ? const Color(0xFFFD8A02)
                          : (canPlay ? Theme.of(context).primaryColor : Colors.grey),
                      width: 17,
                      height: 17,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          video.title,
                          style: Theme.of(context).textTheme.displaySmall,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        Row(
                          children: [
                            Text(
                              video.formattedDuration,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            if (isFree) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.green.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  'free'.tr,
                                  style: const TextStyle(
                                    color: Colors.green,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Icon(Icons.visibility_outlined, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  '${video.viewCount}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilesTab(BundleMobileDetail detail, bool hasAccess) {
    final allPdfs = detail.chapters.expand((c) => c.pdfs).toList();
    if (allPdfs.isEmpty) {
      return const NoDataErrorException();
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          ...allPdfs.map((pdf) {
            final bool canAccess = pdf.isFree || hasAccess;
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.picture_as_pdf,
                      color: Colors.red,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pdf.title,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        if (pdf.formattedFileSize.isNotEmpty)
                          Text(
                            pdf.formattedFileSize,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                      ],
                    ),
                  ),
                  Icon(
                    canAccess ? Icons.download : Icons.lock,
                    color: canAccess ? Theme.of(context).primaryColor : Colors.grey,
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 150),
        ],
      ),
    );
  }

  Widget _buildSyllabusTab(BundleMobileDetail detail) {
    // Show chapter structure as syllabus
    if (detail.chapters.isEmpty) {
      return const NoDataErrorException();
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...detail.chapters.asMap().entries.map((entry) {
            final index = entry.key;
            final chapter = entry.value;
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "${index + 1}",
                      style: Theme.of(context).textTheme.displaySmall!.copyWith(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${"chapter".tr} ${chapter.sortOrder}",
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        Text(
                          chapter.getName(locale),
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        Text(
                          "${chapter.videosCount} ${'videos'.tr}",
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 150),
        ],
      ),
    );
  }

  Widget _buildBriefTab(BundleMobileDetail detail) {
    final description = detail.getDescription(locale);
    final teacher = detail.teachers.isNotEmpty ? detail.teachers.first : null;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bundle Description
          if (description.isNotEmpty) ...[
            Text(
              "aboutBundle".tr,
              style: Theme.of(context).textTheme.displaySmall!.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
          ],

          // Teacher Info
          if (teacher != null) ...[
            Text(
              "aboutTeacher".tr,
              style: Theme.of(context).textTheme.displaySmall!.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      width: 2,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  child: ClipOval(
                    child: teacher.imageUrl != null
                        ? Image.network(
                            teacher.imageUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Image.asset(
                              "assets/images/teacher.png",
                              fit: BoxFit.cover,
                            ),
                          )
                        : Image.asset(
                            "assets/images/teacher.png",
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        teacher.fullName,
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      if (teacher.specialization != null)
                        Text(
                          teacher.specialization!,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      if (teacher.rating > 0)
                        Text(
                          "${"higherRate".tr}: ${teacher.rating.toStringAsFixed(1)}",
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],

          const SizedBox(height: 150),
        ],
      ),
    );
  }

  void _toggleFavorite() async {
    setState(() => favoriteLoading = true);
    await bundlesController.toggleMobileDetailFavorite();
    setState(() => favoriteLoading = false);
  }

  void _showPaymentOptions(BundleMobileDetail detail) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: PaymentOptionsModal(
          bundleId: detail.id,
          bundleTitle: detail.getTitle(locale),
          price: detail.formattedPrice,
          onPaymentSuccess: () {
            bundlesController.fetchMobileDetail(widget.bundleId);
          },
        ),
      ),
    );
  }

  void _showSubscribePrompt() {
    final detail = bundlesController.mobileDetail;
    if (detail == null) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('contentLocked'.tr),
        content: Text('subscribeToAccessContent'.tr),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('cancel'.tr),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showPaymentOptions(detail);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
            ),
            child: Text(
              'subscribeNow'.tr,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
