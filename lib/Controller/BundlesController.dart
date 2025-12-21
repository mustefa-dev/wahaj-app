import 'package:get/get.dart';
import 'package:wahaj/Models/BundleDetail.dart';
import 'package:wahaj/Services/API/bundles.dart';
import 'package:wahaj/Models/Bundle.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class BundlesController extends GetxController {
  BundlesAPI bundlesAPI = BundlesAPI();
  List<Bundle> bundles = [];
  BundleDetails? bundleDetails;

  topRatedBundlesList() async {
    if (bundles.isNotEmpty) return;

    try {
      final response = await bundlesAPI.topRated();
      if (response.data != null) {
        for (var item in response.data) {
          bundles.add(Bundle.fromJson(item));
        }
      }
    } catch (e) {
      print('BundlesController error: $e');
    }
  }

  addBundleToFavorite(String id) async {
    return await bundlesAPI.bundleFavorite(id).then((response) {
      return response.data['Favorite Count'].toString();
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  bundleWithDetails(String id) async {
    await bundlesAPI.bundleWithDetails(id).then((response) {
      bundleDetails = BundleDetails.fromJson(response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}
