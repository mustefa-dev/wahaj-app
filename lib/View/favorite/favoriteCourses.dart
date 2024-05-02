import 'package:flutter/material.dart';
import 'package:wahaj/Controller/FavoriteController.dart';
import 'package:wahaj/View/favorite/widget/savedFolder.dart';
import 'package:wahaj/View/favorite/widget/savedVideo.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/customTabBar.dart';

class FavoriteCourses extends StatefulWidget {
  const FavoriteCourses({super.key});

  @override
  State<FavoriteCourses> createState() => _FavoriteCoursesState();
}

class _FavoriteCoursesState extends State<FavoriteCourses> {
  Future? _future;

  getSavedList() async => await FavoriteController().courses();

  @override
  void initState() {
    _future = getSavedList();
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
                    return Center(
                      child: Text(
                        snapshot.error.toString(),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    );
                  }
                  return const CustomTabBar(
                    tabs: ["folders", "video"],
                    children: [SavedFolders(), SavedVideos()],
                  );
                }),
          ],
        ),
      ),
    );
  }
}
