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
    return SingleChildScrollView(
      child: Column(
        children: widget.files
            .map((file) => GestureDetector(
                  onTap: () {
                    if (file.url != null) {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (builder) => PDFViewerScreen(
                                  path: file.url!, title: file.name)));
                    }
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 32,
                                  height: 32,
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: widget.files.indexOf(file) == 0
                                          ? Theme.of(context).primaryColor
                                          : Theme.of(context).disabledColor),
                                  child: SvgPicture.asset(
                                      (file.isFree == "null" ||
                                              file.isFree == "1")
                                          ? "assets/svg/checkmark.svg"
                                          : "assets/svg/lock.svg"),
                                ),
                                if (widget.files.indexOf(file) <
                                    (widget.files.length - 1))
                                  SizedBox(
                                    width: 20,
                                    height: 31,
                                    child: VerticalDivider(
                                      width: 10,
                                      thickness: 1,
                                      color: Theme.of(context).disabledColor,
                                    ),
                                  )
                              ],
                            ),
                            const SizedBox(
                              width: 16,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        file.name,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      ),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      SvgPicture.asset(
                                        "assets/svg/pdf.svg",
                                        width: 18,
                                      ),
                                    ],
                                  ),
                                  if ((file.isFree == "null" ||
                                      file.isFree == "1"))
                                    Text(
                                      Get.locale!.languageCode == 'ar'
                                          ? file.descriptionAR
                                          : file.descriptionEN,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style:
                                          Theme.of(context).textTheme.bodySmall,
                                    )
                                  else
                                    Text(
                                      "subscribeToDownload".tr,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style:
                                          Theme.of(context).textTheme.bodySmall,
                                    ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          print(file.isFavorite);
                          setState(() {
                            loading = true;
                            selected = file.id;
                          });

                          await favoriteController.makeFileFavorite(file.id)
                              .then((value) {})
                              .catchError((e) {})
                              .whenComplete(() {
                                setState(() {
                                  loading = false;
                                  if(file.isFavorite == "0") {
                                    file.isFavorite = "1";
                                  } else {
                                    file.isFavorite = "0";
                                  }
                                });
                              });
                        },
                        child: (loading && selected == file.id) ? const CircularProgressIndicator.adaptive() : Container(
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 8),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                  width: 1,
                                  color: Theme.of(context).disabledColor)),
                          child: SvgPicture.asset(
                            "assets/svg/${file.isFavorite == "1" ? 'saved' : 'archive'}.svg",
                            color: file.isFavorite == "1" ? null : Colors.black54,
                            width: 17,
                            height: 17,
                          ),
                        ),
                      )
                    ],
                  ),
                ))
            .toList(),
      ),
    );
  }
}