import 'package:wahaj/Services/API/DIO/client.dart';

class BundlesAPI {
  DioClient dioClient = DioClient();

  Future topRated() async {
    return await dioClient.dio.get('courses/with-filters?filters=top');
  }

  Future bundleWithDetails(String id) async {
    return await dioClient.dio.get('courses/$id/course-with-details');
  }

  Future bundleFavorite(String id) async {
    return await dioClient.dio.post('courses/$id/toggle-favorite');
  }
}
