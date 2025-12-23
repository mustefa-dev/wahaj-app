import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wahaj/Controller/BundlesController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/Models/BundleMobileDetail.dart';
import 'package:wahaj/View/bundle/widget/bundleDetailAppBar.dart';
import 'package:wahaj/View/bundle/widget/bundlePaymentPage.dart';
import 'package:wahaj/View/lecturer/lecturerPage.dart';
import 'package:wahaj/View/widget/custom/customTabBar.dart';
import 'package:wahaj/View/widget/custom/image.dart';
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
  bool loading = false;
  String? selectedTeacherId; // null = show all teachers' content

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
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(180),
        child: GetBuilder<BundlesController>(
          builder: (controller) {
            if (controller.mobileDetail == null) {
              return Container(
                height: 180,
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
              image: detail.thumbnailUrl ?? teacher?.imageUrl,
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
                // Subscribe Row (old style)
                Row(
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
                            border: Border.all(
                              width: 1,
                              color: Theme.of(context).disabledColor,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                "assets/svg/${hasAccess ? 'checkmark' : 'key'}.svg",
                                colorFilter: ColorFilter.mode(
                                  Theme.of(context).primaryColor,
                                  BlendMode.srcIn,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                hasAccess ? "subscribedNow".tr : "subscribeWithTeacher".tr,
                                style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Favorite button
                    loading
                        ? const CircularProgressIndicator.adaptive()
                        : GestureDetector(
                            onTap: () async {
                              setState(() {
                                loading = true;
                              });
                              await bundlesController.toggleMobileDetailFavorite();
                              setState(() {
                                loading = false;
                              });
                            },
                            child: Container(
                              alignment: Alignment.center,
                              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: const Color(0xFF099997).withValues(alpha: 0.1),
                              ),
                              child: SvgPicture.asset(
                                "assets/svg/${detail.isFavorited ? 'saved' : 'archive'}.svg",
                                width: 17,
                                height: 17,
                              ),
                            ),
                          ),
                  ],
                ),
                const SizedBox(height: 16),

                // Teachers section (only show if multiple teachers)
                if (detail.teachers.length > 1) ...[
                  _buildTeachersSection(detail.teachers),
                  const SizedBox(height: 16),
                ],

                // CustomTabBar (old style)
                CustomTabBar(
                  height: double.maxFinite,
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

  Widget _buildLecturesTab(BundleMobileDetail detail, bool hasAccess) {
    if (detail.chapters.isEmpty) {
      return const NoDataErrorException();
    }

    // Filter chapters by selected teacher
    final chapters = selectedTeacherId == null
        ? detail.chapters
        : detail.chapters.where((c) => c.teacherId == selectedTeacherId).toList();

    if (chapters.isEmpty) {
      return const NoDataErrorException();
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          // Chapters with TabRecord (old style)
          ...chapters.map((chapter) => TabRecord(
            checkEnable: true,
            subscribed: hasAccess,
            title: chapter.getName(locale),
            description: "${chapter.videosCount} ${'videos'.tr}",
            children: [
              ...chapter.videos.asMap().entries.map((entry) {
                final index = entry.key;
                final video = entry.value;
                final isLast = index == chapter.videos.length - 1;
                return _buildVideoRow(video, hasAccess, !isLast);
              }),
            ],
          )),
          const SizedBox(height: 150),
        ],
      ),
    );
  }

  Widget _buildVideoRow(BundleVideoMobile video, bool hasAccess, bool showDivider) {
    final bool canPlay = video.isFree || hasAccess;

    return GestureDetector(
      onTap: () {
        if (canPlay && video.videoUrl.isNotEmpty) {
          Navigator.of(context, rootNavigator: true).push(
            MaterialPageRoute(
              builder: (builder) => LecturerPage(
                id: video.id,
                platform: Theme.of(context).platform,
              ),
            ),
          );
        } else if (!canPlay) {
          _showSubscribePrompt();
        }
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        color: Theme.of(context).cardColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                // Circle icon with play/lock
                Container(
                  width: 35,
                  height: 35,
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      width: 1.2,
                      color: Theme.of(context).disabledColor,
                    ),
                  ),
                  child: SvgPicture.asset(
                    "assets/svg/${canPlay ? 'play' : 'lock'}.svg",
                    width: 17,
                    height: 17,
                  ),
                ),
                const SizedBox(width: 12),
                // Title and description
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        video.title,
                        style: Theme.of(context).textTheme.displaySmall,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      if (video.description != null)
                        Text(
                          video.description!,
                          style: Theme.of(context).textTheme.bodySmall,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                    ],
                  ),
                ),
              ],
            ),
            // Vertical divider line
            if (showDivider)
              SizedBox(
                width: 35,
                height: 31,
                child: VerticalDivider(
                  width: 10,
                  thickness: 1,
                  color: Theme.of(context).disabledColor,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilesTab(BundleMobileDetail detail, bool hasAccess) {
    // Filter PDFs by selected teacher
    final chapters = selectedTeacherId == null
        ? detail.chapters
        : detail.chapters.where((c) => c.teacherId == selectedTeacherId).toList();
    final allPdfs = chapters.expand((c) => c.pdfs).toList();
    if (allPdfs.isEmpty) {
      return const NoDataErrorException();
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          ...allPdfs.asMap().entries.map((entry) {
            final index = entry.key;
            final pdf = entry.value;
            final bool canAccess = pdf.isFree || hasAccess;
            final bool isLast = index == allPdfs.length - 1;

            return Container(
              width: MediaQuery.of(context).size.width,
              padding: const EdgeInsets.only(top: 10.0),
              color: Theme.of(context).cardColor,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          children: [
                            // Filled circle with checkmark/lock
                            Container(
                              width: 32,
                              height: 32,
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: canAccess
                                    ? Theme.of(context).primaryColor
                                    : Theme.of(context).disabledColor,
                              ),
                              child: SvgPicture.asset(
                                canAccess
                                    ? "assets/svg/checkmark.svg"
                                    : "assets/svg/lock.svg",
                              ),
                            ),
                            // Vertical divider
                            if (!isLast)
                              SizedBox(
                                width: 20,
                                height: 31,
                                child: VerticalDivider(
                                  width: 10,
                                  thickness: 1,
                                  color: Theme.of(context).disabledColor,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              GestureDetector(
                                onTap: (pdf.fileUrl.isNotEmpty && canAccess)
                                    ? () async {
                                        final uri = Uri.parse(pdf.fileUrl);
                                        if (await canLaunchUrl(uri)) {
                                          await launchUrl(uri, mode: LaunchMode.externalApplication);
                                        }
                                      }
                                    : null,
                                child: Text(
                                  pdf.title,
                                  style: Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                              if (pdf.description != null)
                                Text(
                                  pdf.description!,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Download and share buttons
                  if (pdf.fileUrl.isNotEmpty && canAccess)
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () async {
                            final uri = Uri.parse(pdf.fileUrl);
                            if (await canLaunchUrl(uri)) {
                              await launchUrl(uri, mode: LaunchMode.externalApplication);
                            }
                          },
                          child: SvgPicture.asset(
                            "assets/svg/downloads.svg",
                            colorFilter: ColorFilter.mode(
                              Theme.of(context).primaryColor,
                              BlendMode.srcIn,
                            ),
                            width: 22,
                            height: 22,
                          ),
                        ),
                        const SizedBox(width: 5),
                      ],
                    ),
                ],
              ),
            );
          }),
          const SizedBox(height: 200),
        ],
      ),
    );
  }

  Widget _buildSyllabusTab(BundleMobileDetail detail) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: Column(
        children: [
          // Curriculum Time Row
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).disabledColor,
                  border: Border.all(width: 1, color: Colors.grey.shade300),
                ),
                child: SvgPicture.asset("assets/svg/clock_dash.svg"),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "${"curriculumTime".tr} ${detail.formattedDuration}",
                  maxLines: 2,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Description Row
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).disabledColor,
                  border: Border.all(width: 1, color: Colors.grey.shade300),
                ),
                child: SvgPicture.asset("assets/svg/book2.svg"),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  detail.getDescription(locale).isNotEmpty
                      ? detail.getDescription(locale)
                      : "${detail.totalVideos} ${'videos'.tr}, ${detail.totalPdfs} ${'folders'.tr}",
                  maxLines: 4,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 150),
        ],
      ),
    );
  }

  Widget _buildBriefTab(BundleMobileDetail detail) {
    final description = detail.getDescription(locale);

    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: Text(
        description.isNotEmpty ? description : "noDescription".tr,
        style: Theme.of(context).textTheme.displaySmall,
      ),
    );
  }

  Widget _buildTeachersSection(List<BundleTeacherMobile> teachers) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: teachers.length + 1, // +1 for "All" option
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          if (index == 0) {
            // "All" option
            final isSelected = selectedTeacherId == null;
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedTeacherId = null;
                });
              },
              child: Container(
                width: 75,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    width: 2,
                    color: isSelected
                        ? Theme.of(context).primaryColor
                        : Theme.of(context).disabledColor,
                  ),
                  color: isSelected
                      ? Theme.of(context).primaryColor.withValues(alpha: 0.1)
                      : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected
                            ? Theme.of(context).primaryColor.withValues(alpha: 0.2)
                            : Theme.of(context).disabledColor,
                      ),
                      child: Icon(
                        Icons.people,
                        size: 24,
                        color: isSelected
                            ? Theme.of(context).primaryColor
                            : Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'all'.tr,
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontSize: 11,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected
                            ? Theme.of(context).primaryColor
                            : Colors.grey.shade600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            );
          }

          // Teacher card
          final teacher = teachers[index - 1];
          final isSelected = selectedTeacherId == teacher.id;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedTeacherId = teacher.id;
              });
            },
            child: Container(
              width: 75,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  width: 2,
                  color: isSelected
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).disabledColor,
                ),
                color: isSelected
                    ? Theme.of(context).primaryColor.withValues(alpha: 0.1)
                    : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        width: 2,
                        color: isSelected
                            ? Theme.of(context).primaryColor
                            : Colors.grey.shade300,
                      ),
                    ),
                    child: ClipOval(
                      child: teacher.imageUrl != null
                          ? ImageWidget(
                              width: 41,
                              height: 41,
                              image: teacher.imageUrl!,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
                              child: Icon(
                                Icons.person,
                                size: 24,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    teacher.fullName.split(' ').first,
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      fontSize: 11,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected
                          ? Theme.of(context).primaryColor
                          : Colors.grey.shade600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showPaymentOptions(BundleMobileDetail detail) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (builder) => BundlePaymentPage(
          bundleId: detail.id,
          bundleTitle: detail.getTitle(locale),
          price: detail.formattedPrice,
          thumbnailUrl: detail.thumbnailUrl,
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
