import 'package:get/get.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Models/ReviewList.dart';
import 'package:wahaj/Services/API/reviews.dart';

class ReviewsController extends GetxController {
  ReviewAPI reviewAPI = ReviewAPI();
  ReviewListModal? list;

  reviewList(int id) async {
    await reviewAPI.courses(id).then((response) {
      list = ReviewListModal.fromJson(list, response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}
