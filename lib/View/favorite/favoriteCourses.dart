import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/FavoriteController.dart';
import 'package:wahaj/View/lecturer/lecturerPage.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/image.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class FavoriteCourses extends StatefulWidget {
  const FavoriteCourses({super.key});

  @override
  State<FavoriteCourses> createState() => _FavoriteCoursesState();
}

class _FavoriteCoursesState extends State<FavoriteCourses> {
  final FavoriteController favoriteController = Get.find();
  Future? _future;
  bool loading = false;
  String? message;
  String? selected;

  getSavedList() async => await favoriteController.videos();

  @override
  void initState() {
    _future = getSavedList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final platform = Theme.of(context).platform;
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: CustomAppBar(title: 'favorite'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        child: Column(
          children: [
            FutureBuilder(
                future: _future,
                builder: (ctx, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 15.0),
                        child: CircularProgressIndicator.adaptive(),
                      ),
                    );
                  } else if (snapshot.hasError) {
                    return const NoDataErrorException();
                  }
                  return !favoriteController.hasData
                      ? const NoDataErrorException()
                      : Column(
                          children: favoriteController.favoriteList!.data
                              .map((item) => GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (builder) =>
                                                  LecturerPage(
                                                    id: item.id, platform: platform,)));
                                    },
                                    child: Padding(
                                      padding:
                                          const EdgeInsets.only(bottom: 10.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          ImageWidget(
                                            height: 50,
                                            width: 50,
                                            image: item.thumbnail,
                                            radius: 16,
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
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .displaySmall,
                                                ),
                                                if (item.courseTitle != null)
                                                  Text(
                                                    item.courseTitle!,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodySmall,
                                                  ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          (loading && selected == item.id) ? const Center(child: CircularProgressIndicator.adaptive(),) : GestureDetector(
                                            onTap: () async {
                                              setState(() {
                                                loading = true;
                                                selected = item.id;
                                              });
                                              await favoriteController.makeVideoFavorite(item.id).then((value) {
                                                setState(() {
                                                  favoriteController.favoriteList!.data.removeWhere((element) => element.id == item.id);
                                                });
                                              }).catchError((error) {
                                                print(error);
                                              }).whenComplete(() {
                                                setState(() {
                                                  loading = false;
                                                });
                                              });
                                            },
                                              child: SvgPicture.asset("assets/svg/delete.svg"))
                                          // DropdownButton<String>(
                                          //   underline: const SizedBox(),
                                          //   elevation: 0,
                                          //   isExpanded: false,
                                          //   isDense: false,
                                          //   dropdownColor:
                                          //       Theme.of(context).cardColor,
                                          //   padding: EdgeInsets.zero,
                                          //   alignment: Alignment.topCenter,
                                          //   icon: Container(
                                          //     width: 40,
                                          //     height: 40,
                                          //     padding: const EdgeInsets.all(6),
                                          //     decoration: BoxDecoration(
                                          //         shape: BoxShape.circle,
                                          //         border: Border.all(
                                          //             width: 0.8,
                                          //             color: Colors
                                          //                 .grey.shade400)),
                                          //     child: SvgPicture.asset(
                                          //         "assets/svg/menu.svg",
                                          //         color: Colors.grey.shade400),
                                          //   ),
                                          //   items: <String>['deletedFavorites']
                                          //       .map((String value) {
                                          //     return DropdownMenuItem<String>(
                                          //       value: value,
                                          //       child: Container(
                                          //         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                          //         decoration: BoxDecoration(
                                          //             color: Theme.of(context)
                                          //                 .cardColor,
                                          //             border: Border.all(
                                          //                 width: 0.8,
                                          //                 color: Colors
                                          //                     .grey.shade400),
                                          //             borderRadius:
                                          //                 BorderRadius.circular(
                                          //                     20)),
                                          //         child: Text(
                                          //           value.tr,
                                          //           style: Theme.of(context)
                                          //               .textTheme
                                          //               .displaySmall,
                                          //         ),
                                          //       ),
                                          //     );
                                          //   }).toList(),
                                          //   onChanged: (_) {},
                                          // )
                                        ],
                                      ),
                                    ),
                                  ))
                              .toList(),
                        );
                }),
          ],
        ),
      ),
    );
  }
}
