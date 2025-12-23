import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/FavoriteController.dart';
import 'package:wahaj/Models/File.dart';
import 'package:wahaj/View/ministries/pdfViewer.dart';

class LecturerAttachmentsWidget extends StatefulWidget {
  final List<File> files;
  const LecturerAttachmentsWidget({super.key, required this.files});

  @override
  State<LecturerAttachmentsWidget> createState() =>
      _LecturerAttachmentsWidgetState();
}

class _LecturerAttachmentsWidgetState extends State<LecturerAttachmentsWidget> {
  final FavoriteController favoriteController = Get.find();
  bool loading = false;
  String? selected;

  @override
  Widget build(BuildContext context) {
    if (widget.files.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                "assets/svg/document.svg",
                width: 64,
                height: 64,
                colorFilter: ColorFilter.mode(
                  Colors.grey.shade400,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "noAttachments".tr,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: widget.files.asMap().entries.map((entry) {
          final index = entry.key;
          final file = entry.value;
          final isFirst = index == 0;
          final isLast = index == widget.files.length - 1;
          final isAccessible = file.isFree == "null" || file.isFree == "1" || file.isFree == "true";

          return GestureDetector(
            onTap: () {
              if (file.url != null && isAccessible) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (builder) => PDFViewerScreen(
                      path: file.url!,
                      title: file.name,
                    ),
                  ),
                );
              }
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 4),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Timeline Column
                    SizedBox(
                      width: 40,
                      child: Column(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isAccessible
                                  ? (isFirst
                                      ? Theme.of(context).primaryColor
                                      : Theme.of(context).primaryColor.withOpacity(0.2))
                                  : Colors.grey.shade300,
                              border: Border.all(
                                color: isAccessible
                                    ? Theme.of(context).primaryColor
                                    : Colors.grey.shade400,
                                width: 2,
                              ),
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                isAccessible
                                    ? "assets/svg/checkmark.svg"
                                    : "assets/svg/lock.svg",
                                width: 16,
                                height: 16,
                                colorFilter: ColorFilter.mode(
                                  isAccessible
                                      ? (isFirst ? Colors.white : Theme.of(context).primaryColor)
                                      : Colors.grey.shade600,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          if (!isLast)
                            Expanded(
                              child: Container(
                                width: 2,
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                color: Theme.of(context).primaryColor.withOpacity(0.3),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Content Card
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isAccessible
                                ? Colors.grey.shade200
                                : Colors.grey.shade300,
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.03),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            // PDF Icon
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.red.shade50,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  "assets/svg/pdf.svg",
                                  width: 24,
                                  height: 24,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // File Info
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    file.name,
                                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  if (isAccessible)
                                    Text(
                                      Get.locale!.languageCode == 'ar'
                                          ? file.descriptionAR
                                          : file.descriptionEN,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                        color: Colors.grey.shade600,
                                      ),
                                    )
                                  else
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.lock_outline,
                                          size: 12,
                                          color: Colors.orange.shade700,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          "subscribeToDownload".tr,
                                          style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                            color: Colors.orange.shade700,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            // Favorite Button
                            GestureDetector(
                              onTap: () async {
                                setState(() {
                                  loading = true;
                                  selected = file.id;
                                });

                                await favoriteController
                                    .makeFileFavorite(file.id)
                                    .then((value) {})
                                    .catchError((e) {})
                                    .whenComplete(() {
                                  setState(() {
                                    loading = false;
                                    if (file.isFavorite == "0") {
                                      file.isFavorite = "1";
                                    } else {
                                      file.isFavorite = "0";
                                    }
                                  });
                                });
                              },
                              child: (loading && selected == file.id)
                                  ? const SizedBox(
                                      width: 36,
                                      height: 36,
                                      child: Padding(
                                        padding: EdgeInsets.all(8),
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      ),
                                    )
                                  : Container(
                                      width: 36,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        color: file.isFavorite == "1"
                                            ? Theme.of(context).primaryColor.withOpacity(0.1)
                                            : Colors.grey.shade100,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: file.isFavorite == "1"
                                              ? Theme.of(context).primaryColor.withOpacity(0.3)
                                              : Colors.grey.shade300,
                                          width: 1,
                                        ),
                                      ),
                                      child: Center(
                                        child: SvgPicture.asset(
                                          "assets/svg/${file.isFavorite == "1" ? 'saved' : 'archive'}.svg",
                                          width: 18,
                                          height: 18,
                                          colorFilter: ColorFilter.mode(
                                            file.isFavorite == "1"
                                                ? Theme.of(context).primaryColor
                                                : Colors.grey.shade600,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}