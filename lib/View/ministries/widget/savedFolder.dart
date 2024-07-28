import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Models/SavedFoldersRecord.dart';
import 'package:wahaj/View/ministries/pdfViewer.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class SavedFolders extends StatelessWidget {
  final List<SavedFoldersRecord>? list;
  const SavedFolders({super.key, this.list,});

  @override
  Widget build(BuildContext context) {
    return (list == null || list!.isEmpty) ? const NoDataErrorException() : SingleChildScrollView(
      child: Column(
        children: list!.map((item) => GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (builder) => PDFViewerScreen(
              title: item.title,
              path: item.path
            )));
          },
          child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(
                  vertical: 14, horizontal: 12),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                  border: Border.all(
                      width: 1, color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(24)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 25,
                          height: 25,
                          child: SvgPicture.asset("assets/svg/pdf.svg"),
                        ),
                        const SizedBox(
                          width: 16,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall,
                              ),
                              Text(
                                item.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall,
                              ),
                              if(item.subtitle != null) Container(
                                width: MediaQuery.of(context).size.width * 0.55,
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(width: 1, color: Colors.grey.shade400)
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset("assets/svg/book.svg", color: Theme.of(context).primaryColor, width: 20,),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 5.0),
                                      child: Text("academicYear".tr, style: Theme.of(context).textTheme.bodySmall,),
                                    ),
                                    Text(item.subtitle!, overflow: TextOverflow.ellipsis, maxLines: 1, style: Theme.of(context).textTheme.headlineSmall,),
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),

                  if(item.favorite) Container(
                    height: 40,
                    width: 40,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            width: 1,
                            color:
                            Theme.of(context).disabledColor)),
                    child: SvgPicture.asset(
                      "assets/svg/saved.svg",
                      width: 18,
                      color: Theme.of(context).primaryColor,
                    ),
                  )
                ],
              )),
        )).toList(),
      ),
    );
  }
}
