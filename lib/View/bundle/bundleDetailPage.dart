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
import 'package:wahaj/View/widget/custom/noData.dart';

class BundleDetailPage extends StatefulWidget {
  final String bundleId;
  const BundleDetailPage({super.key, required this.bundleId});

  @override
  State<BundleDetailPage> createState() => _BundleDetailPageState();
}

class _BundleDetailPageState extends State<BundleDetailPage>
    with SingleTickerProviderStateMixin {
  final BundlesController bundlesController = Get.find();
  final StudentsController studentsController = Get.find();
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    bundlesController.fetchMobileDetail(widget.bundleId);
  }

  @override
  void dispose() {
    _tabController.dispose();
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
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(22)),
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
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Subscribe Status Row
                _buildSubscribeRow(detail, hasAccess),
                const SizedBox(height: 16),

                // Tab Bar
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).disabledColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(4),
                  child: TabBar(
                    controller: _tabController,
                    indicator: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Theme.of(context).primaryColor,
                        width: 1,
                      ),
                    ),
                    labelColor: Theme.of(context).primaryColor,
                    unselectedLabelColor: Colors.grey.shade600,
                    labelStyle: Theme.of(context).textTheme.bodySmall!.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    unselectedLabelStyle: Theme.of(context).textTheme.bodySmall!.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
                    dividerColor: Colors.transparent,
                    indicatorSize: TabBarIndicatorSize.tab,
                    labelPadding: EdgeInsets.zero,
                    tabs: [
                      Tab(text: "lectures".tr),
                      Tab(text: "folders".tr),
                      Tab(text: "syllabic".tr),
                      Tab(text: "aboutTeacher".tr),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Tab Content
                SizedBox(
                  height: size.height * 0.55,
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildLecturesTab(detail, hasAccess),
                      _buildFilesTab(detail, hasAccess),
                      _buildSyllabusTab(detail),
                      _buildBriefTab(detail),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSubscribeRow(BundleMobileDetail detail, bool hasAccess) {
    return GestureDetector(
      onTap: () {
        if (!hasAccess) {
          _showPaymentOptions(detail);
        }
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            "assets/svg/${hasAccess ? 'checkmark' : 'key'}.svg",
            width: 18,
            height: 18,
            colorFilter: ColorFilter.mode(
              hasAccess ? Colors.green : Theme.of(context).primaryColor,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            hasAccess ? "subscribedNow".tr : "subscribeWithTeacher".tr,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: hasAccess ? Colors.green : Theme.of(context).primaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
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
          ...detail.chapters.map((chapter) => _buildChapterCard(chapter, hasAccess, platform)),
          const SizedBox(height: 150),
        ],
      ),
    );
  }

  Widget _buildChapterCard(BundleChapterMobile chapter, bool hasAccess, TargetPlatform platform) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: Theme.of(context).primaryColor,
              width: 1.5,
            ),
          ),
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: Colors.grey.shade300,
              width: 1,
            ),
          ),
          backgroundColor: Theme.of(context).primaryColor.withAlpha(20),
          collapsedBackgroundColor: Theme.of(context).cardColor,
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          childrenPadding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
          // Arrow on the left (leading position in RTL)
          trailing: Icon(
            Icons.keyboard_arrow_down,
            color: Colors.grey.shade600,
            size: 28,
          ),
          // Filled teardrop icon on the right (trailing position in RTL)
          leading: _buildTeardropIcon(hasAccess),
          title: Text(
            "${"chapter".tr} ${_getChapterName(chapter.sortOrder)}",
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            chapter.getName(locale),
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: Colors.grey.shade600,
            ),
          ),
          children: [
            ...chapter.videos.map((video) => _buildVideoItem(video, hasAccess, platform)),
          ],
        ),
      ),
    );
  }

  Widget _buildTeardropIcon(bool hasAccess) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: hasAccess ? Theme.of(context).primaryColor : Theme.of(context).disabledColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(18),
          topRight: Radius.circular(18),
          bottomLeft: Radius.circular(18),
          bottomRight: Radius.circular(4),
        ),
      ),
      child: Center(
        child: hasAccess
            ? const Icon(Icons.play_arrow, color: Colors.white, size: 20)
            : const Icon(Icons.lock, color: Colors.white, size: 16),
      ),
    );
  }

  String _getChapterName(int sortOrder) {
    if (locale == 'ar') {
      switch (sortOrder) {
        case 1:
          return 'الاول';
        case 2:
          return 'الثاني';
        case 3:
          return 'الثالث';
        case 4:
          return 'الرابع';
        case 5:
          return 'الخامس';
        case 6:
          return 'السادس';
        case 7:
          return 'السابع';
        case 8:
          return 'الثامن';
        case 9:
          return 'التاسع';
        case 10:
          return 'العاشر';
        default:
          return sortOrder.toString();
      }
    }
    return sortOrder.toString();
  }

  Widget _buildVideoItem(BundleVideoMobile video, bool hasAccess, TargetPlatform platform) {
    final bool canPlay = video.isFree || hasAccess;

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
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Row(
          children: [
            // Duration pill on the LEFT
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Theme.of(context).primaryColor,
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    video.formattedDuration,
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.access_time,
                    size: 16,
                    color: Theme.of(context).primaryColor,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Title and subtitle in the middle (expanded)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    video.title,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    video.description ?? "videoDuration".tr,
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: Colors.grey.shade500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Teardrop icon on the RIGHT
            _buildTeardropIcon(canPlay),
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
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.picture_as_pdf,
                        color: Colors.red,
                        size: 24,
                      ),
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
                    color: canAccess ? Theme.of(context).primaryColor : Theme.of(context).disabledColor,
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
                      color: Theme.of(context).primaryColor.withAlpha(26),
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
                          "${"chapter".tr} ${_getChapterName(chapter.sortOrder)}",
                          style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            color: Theme.of(context).disabledColor,
                          ),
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
          // Teacher Info
          if (teacher != null) ...[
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
                        style: Theme.of(context).textTheme.displaySmall!.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (teacher.specialization != null)
                        Text(
                          teacher.specialization!,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],

          // Bundle Description
          if (description.isNotEmpty) ...[
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],

          const SizedBox(height: 150),
        ],
      ),
    );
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
