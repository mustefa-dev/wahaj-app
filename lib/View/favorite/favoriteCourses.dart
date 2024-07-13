import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/FavoriteController.dart';
import 'package:wahaj/View/favorite/widget/favoriteFiles.dart';
import 'package:wahaj/View/favorite/widget/savedVideo.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/customTabBar.dart';

class FavoriteCourses extends StatefulWidget {
  const FavoriteCourses({super.key});

  @override
  State<FavoriteCourses> createState() => _FavoriteCoursesState();
}

class _FavoriteCoursesState extends State<FavoriteCourses> {
  final FavoriteController favoriteController = Get.find();

  @override
  void initState() {
    favoriteController.clear();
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
          child: CustomTabBar(
            tabs: const ["video", "attachment"],
            height: MediaQuery.of(context).size.height * 0.7,
            children: const [SavedVideos(), FavoriteFiles()],
          )),
    );
  }
}
