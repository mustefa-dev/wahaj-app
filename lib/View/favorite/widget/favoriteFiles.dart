import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/FavoriteController.dart';
import 'package:wahaj/View/ministries/pdfViewer.dart';
import 'package:wahaj/View/widget/button/secondaryButton.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class FavoriteFiles extends StatefulWidget {
  const FavoriteFiles({Key? key}) : super(key: key);

  @override
  State<FavoriteFiles> createState() => _FavoriteFilesState();
}

class _FavoriteFilesState extends State<FavoriteFiles> {
  final FavoriteController favoriteController = Get.find();
  Future? _future;
  bool loading = false;
  bool loadingMore = false;
  String? message;
  String? selected;

  getSavedList() async => await favoriteController.files().whenComplete(() {
        setState(() {
          loadingMore = false;
        });
      });

  @override
  void initState() {
    _future = getSavedList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const CircularProgressIndicator.adaptive();
          } else if (snapshot.hasError) {
            return const NoDataErrorException();
          }
          return !favoriteController.hasFile
              ? const NoDataErrorException()
              : Column(
                  children: [
                    ...favoriteController.fileList!.data.map((item) =>
                        Container(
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
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (builder) =>
                                                PDFViewerScreen(
                                                    title: item.name,
                                                    path: item.url)));
                                  },
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width: 25,
                                        height: 25,
                                        child: SvgPicture.asset(
                                            "assets/svg/pdf.svg"),
                                      ),
                                      const SizedBox(
                                        width: 16,
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.name,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall,
                                          ),
                                          Text(
                                            Get.locale!.languageCode == 'ar'
                                                ? item.descriptionAR
                                                : item.descriptionEN,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                                (loading && selected == item.id)
                                    ? const Center(
                                        child: CircularProgressIndicator
                                            .adaptive(),
                                      )
                                    : GestureDetector(
                                        onTap: () async {
                                          setState(() {
                                            loading = true;
                                            selected = item.id;
                                          });
                                          await favoriteController
                                              .makeFileFavorite(item.id)
                                              .then((value) {
                                            setState(() {
                                              favoriteController
                                                  .fileList!.data
                                                  .removeWhere((element) =>
                                              element.id == item.id);
                                            });
                                          }).catchError((error) {
                                          }).whenComplete(() {
                                            setState(() {
                                              loading = false;
                                            });
                                          });
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 8),
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(24),
                                              border: Border.all(
                                                  width: 1,
                                                  color: Theme.of(context)
                                                      .disabledColor)),
                                          child: SvgPicture.asset(
                                            "assets/svg/saved.svg",
                                            width: 18,
                                          ),
                                        ),
                                      ),
                              ],
                            ))),
                    const SizedBox(
                      height: 20,
                    ),
                    if (favoriteController.hasMore)
                      loadingMore
                          ? const Center(
                              child: CircularProgressIndicator.adaptive(),
                            )
                          : SecondaryButton(
                              title: 'loadMore',
                              onTapFun: () async {
                                setState(() {
                                  loadingMore = true;
                                });
                                getSavedList();
                              }),
                  ],
                );
        });
  }
}
