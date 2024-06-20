import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Models/File.dart';
import 'package:wahaj/View/ministries/pdfViewer.dart';

class LecturerAttachmentsWidget extends StatelessWidget {
  final List<File> files;
  const LecturerAttachmentsWidget({super.key, required this.files});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: files.map((file) => GestureDetector(
          onTap: () {
            if(file.url != null) {
              Navigator.push(context, MaterialPageRoute(builder: (builder) => PDFViewerScreen(path: file.url!, title: file.name)));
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
                              color: files.indexOf(file) == 0 ? Theme.of(context).primaryColor : Theme.of(context).disabledColor),
                          child: SvgPicture.asset((file.isFree == "null" || file.isFree == "1") ? "assets/svg/checkmark.svg" : "assets/svg/lock.svg"),
                        ),
                        if(files.indexOf(file) < (files.length - 1))SizedBox(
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
                          Text(
                            file.name,
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                          Text(
                            Get.locale!.languageCode == 'ar' ? file.descriptionAR : file.descriptionEN,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Container(
                alignment: Alignment.center,
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                        width: 1, color: Theme.of(context).disabledColor)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3.0),
                      child: SvgPicture.asset(
                        "assets/svg/PDF_badge.svg",
                        width: 18,
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Text(
                      "110 ص",
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall!
                          .copyWith(fontWeight: FontWeight.normal),
                    )
                  ],
                ),
              )
            ],
          ),
        )).toList(),
      ),
    );
  }
}
