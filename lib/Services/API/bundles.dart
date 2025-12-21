import 'package:wahaj/Services/API/DIO/client.dart';

class BundlesAPI {
  DioClient dioClient = DioClient();

  Future topRated() async {
    return await dioClient.dio.get('bundles/top-rated');
  }

  Future bundleWithDetails(String id) async {
    return await dioClient.dio.get('bundles/$id/content');
  }

  Future bundleFavorite(String id) async {
    return await dioClient.dio.post('bundles/$id/toggle-favorite');
  }
}
