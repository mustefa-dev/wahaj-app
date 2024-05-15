import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/ReviewsController.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';

class ReviewScreen extends StatefulWidget {
  final int id;
  const ReviewScreen({super.key, required this.id});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final ReviewsController reviewsController = Get.find();
  Future? _future;

  getReviewList() async => await reviewsController.reviewList(widget.id);

  @override
  void initState() {
    _future = getReviewList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: CustomAppBar(title: 'myReviews'),
      ),
      body: FutureBuilder(
        future: _future,
        builder: (ctx, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator.adaptive(),);
          } else if(snapshot.hasError) {
            return Text(snapshot.error!.toString());
          }
          return const SingleChildScrollView(
            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: Column(
              children: [
              ],
            ),
          );
        },
      ),
    );
  }
}
