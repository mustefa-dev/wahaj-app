import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/FavoriteController.dart';
import 'package:wahaj/Controller/SubjectController.dart';
import 'package:wahaj/Models/Subject.dart';
import 'package:wahaj/Models/enum.dart';
import 'package:wahaj/View/favorite/widget/favoriteFiles.dart';
import 'package:wahaj/View/favorite/widget/savedVideo.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/subjectSelectField.dart';

class FavoriteCourses extends StatefulWidget {
  const FavoriteCourses({super.key});

  @override
  State<FavoriteCourses> createState() => _FavoriteCoursesState();
}

class _FavoriteCoursesState extends State<FavoriteCourses> {
  final FavoriteController favoriteController = Get.find();
  final SubjectController subjectController = Get.find();
  FavoriteType tab = FavoriteType.lectures;
  Future? _future;
  Subject? selected;

  getSubjectList() async =>
      await subjectController.getSubjectsList().then((value) {
        setState(() {
          selected = subjectController.subjects[0];
        });
      });

  getFavoriteFun() async {
    favoriteController.clear();
    switch (tab) {
      case FavoriteType.lectures:
        return null;
      case FavoriteType.video:
        return null;
      case FavoriteType.attachment:
        return await subjectController.getFavoriteFiles(selected!.id);
    }
  }

  @override
  void initState() {
    favoriteController.clear();
    _future = getSubjectList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: CustomAppBar(title: 'favorite'),
      ),
      body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                decoration: BoxDecoration(
                  color: Theme.of(context).disabledColor,
                  borderRadius: BorderRadius.circular(
                    18.0,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: FavoriteType.values
                      .map((e) => Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  tab = e;
                                });
                              },
                              child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 2),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: tab == e
                                        ? Theme.of(context).cardColor
                                        : Theme.of(context).disabledColor,
                                    borderRadius: BorderRadius.circular(
                                      12.0,
                                    ),
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        "assets/svg/clipboard.svg",
                                        color: tab == e
                                            ? Theme.of(context).primaryColor
                                            : null,
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Text(
                                        e.name.tr,
                                        style: tab == e
                                            ? Theme.of(context)
                                                .textTheme
                                                .headlineSmall!
                                                .copyWith(
                                                    fontWeight:
                                                        FontWeight.normal)
                                            : Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                      ),
                                    ],
                                  )),
                            ),
                          ))
                      .toList(),
                ),
              ),
              const SizedBox(height: 20,),
              // FutureBuilder(
              //     future: _future,
              //     builder: (builder, snapshot) {
              //       if (snapshot.connectionState == ConnectionState.waiting) {
              //         return const CircularProgressIndicator.adaptive();
              //       } else {
              //         return Padding(
              //           padding: const EdgeInsets.symmetric(vertical: 10),
              //           child: SubjectSelectListField(
              //             selected: selected,
              //             list: subjectController.subjects,
              //             onChange: (value) {
              //               favoriteController.clear();
              //
              //               setState(() {
              //                 selected = value;
              //               });
              //             },
              //           ),
              //         );
              //       }
              //     }),
              // FavoriteFiles(),
              FutureBuilder(
                  future: getFavoriteFun(),
                  builder: (builder, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator.adaptive();
                    } else {
                      if(tab == FavoriteType.attachment) return const FavoriteFiles();
                      // if (tab == "lectures") return const FavoriteFiles();
                      if (tab == FavoriteType.video) return const SavedVideos();
                      // if (tab == "attachment") const FavoriteFiles();
                    }
                    return const SizedBox();
                  }),

              // const SizedBox(
              //   height: 20,
              // ),
              // if (favoriteController.hasMore)
              //   loadingMore
              //       ? const Center(
              //     child: CircularProgressIndicator.adaptive(),
              //   )
              //       : SecondaryButton(
              //       title: 'loadMore',
              //       onTapFun: () async {
              //         setState(() {
              //           loadingMore = true;
              //         });
              //         getSavedList();
              //       }),
            ],
          )),
    );
  }
}
