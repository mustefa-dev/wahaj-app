import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/FavoriteController.dart';
import 'package:wahaj/View/lecturer/lecturerPage.dart';
import 'package:wahaj/View/widget/button/secondaryButton.dart';
import 'package:wahaj/View/widget/custom/image.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class SavedVideos extends StatefulWidget {
  final int id;
  const SavedVideos({super.key, required this.id});

  @override
  State<SavedVideos> createState() => _SavedVideosState();
}

class _SavedVideosState extends State<SavedVideos> {
  final FavoriteController favoriteController = Get.find();
  Future? _future;
  bool loading = false;
  bool loadingMore = false;
  String? message;
  String? selected;

  getSavedList() async => await favoriteController.videos().whenComplete(() {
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
    final platform = Theme.of(context).platform;
    return FutureBuilder(
      future: _future,
      builder: (context, snapshot) {
        if(snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator.adaptive();
        } else if(snapshot.hasError) {
          return const NoDataErrorException();
        }
        return !favoriteController.hasData ? const NoDataErrorException() : Column(
          children: [
            ...favoriteController.favoriteList!.data.map((item) => GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (builder) => LecturerPage(
                                  id: item.id,
                                  platform: platform,
                                )));
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.displaySmall,
                              ),
                              if (item.courseTitle != null)
                                Text(
                                  item.courseTitle!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        (loading && selected == item.id)
                            ? const Center(
                                child: CircularProgressIndicator.adaptive(),
                              )
                            : GestureDetector(
                                onTap: () async {
                                  setState(() {
                                    loading = true;
                                    selected = item.id;
                                  });
                                  await favoriteController
                                      .makeVideoFavorite(item.id)
                                      .then((value) {
                                    setState(() {
                                      favoriteController.favoriteList!.data
                                          .removeWhere(
                                              (element) => element.id == item.id);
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
                      ],
                    ),
                  ),
                )),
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
      }
    );
  }
}
