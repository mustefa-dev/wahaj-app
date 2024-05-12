import 'package:get/get.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Services/API/reviews.dart';

class ReviewsController extends GetxController {
  ReviewAPI reviewAPI = ReviewAPI();
  List<dynamic> list = [];

  reviewList(int id) async {
    await reviewAPI.courses(id).then((response) {
      response.data['data'].forEach((item) {
        // list.add(NotificationModal.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}