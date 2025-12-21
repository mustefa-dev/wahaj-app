import 'package:wahaj/Services/API/DIO/client.dart';

class ReviewAPI {
  DioClient dioClient = DioClient();

  Future bundles(String bundleId) async {
    return await dioClient.dio.get('bundles/$bundleId/reviews');
  }

  Future createReview(String bundleId, int rating, String comment) async {
    return await dioClient.dio.post('bundles/$bundleId/reviews', data: {
      'rating': rating,
      'comment': comment,
    });
  }

  Future deleteReview(String reviewId) async {
    return await dioClient.dio.delete('bundles/reviews/$reviewId');
  }
}