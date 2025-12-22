import 'package:get/get.dart';
import 'package:wahaj/Models/BundleDetail.dart';
import 'package:wahaj/Models/BundleMobileDetail.dart';
import 'package:wahaj/Services/API/bundles.dart';
import 'package:wahaj/Models/Bundle.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

/// Payment methods enum matching backend
class PaymentMethod {
  static const int activationCode = 0;
  static const int zainCash = 1;
  static const int qiCard = 6;
  static const int sadad = 7;
  static const int test = 99;
}

class BundlesController extends GetxController {
  BundlesAPI bundlesAPI = BundlesAPI();
  List<Bundle> bundles = [];
  BundleDetails? bundleDetails;

  // Mobile detail state
  BundleMobileDetail? mobileDetail;
  bool isLoadingMobileDetail = false;
  String? mobileDetailError;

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

  /// Fetch bundle mobile detail with subscription status
  Future<void> fetchMobileDetail(String bundleId) async {
    isLoadingMobileDetail = true;
    mobileDetailError = null;
    update();

    try {
      final response = await bundlesAPI.getMobileDetail(bundleId);
      mobileDetail = BundleMobileDetail.fromJson(response.data);
      isLoadingMobileDetail = false;
      update();
    } catch (e) {
      isLoadingMobileDetail = false;
      mobileDetailError = e.toString();
      update();
      print('fetchMobileDetail error: $e');
    }
  }

  /// Toggle favorite for mobile detail
  Future<void> toggleMobileDetailFavorite() async {
    if (mobileDetail == null) return;

    try {
      final response = await bundlesAPI.bundleFavorite(mobileDetail!.id);
      final isFavorite = response.data['IsFavorite'] ?? response.data['isFavorite'] ?? false;

      // Update local state - isFavorited is mutable
      mobileDetail!.isFavorited = isFavorite;
      update();
    } catch (e) {
      print('toggleMobileDetailFavorite error: $e');
    }
  }

  /// Initiate payment for bundle
  /// Returns PaymentInitResponse data or throws exception
  Future<Map<String, dynamic>> initiatePayment(
    String bundleId,
    int paymentMethod, {
    String? phoneNumber,
    String? activationCode,
  }) async {
    try {
      final response = await bundlesAPI.initiatePayment(
        bundleId,
        paymentMethod,
        phoneNumber: phoneNumber,
        activationCode: activationCode,
      );

      // If payment was successful and immediate (like test mode), refresh detail
      if (response.data['success'] == true && paymentMethod == PaymentMethod.test) {
        await fetchMobileDetail(bundleId);
      }

      return Map<String, dynamic>.from(response.data);
    } catch (e) {
      throw CustomErrorException(e).toString();
    }
  }

  /// Clear mobile detail when leaving page
  void clearMobileDetail() {
    mobileDetail = null;
    isLoadingMobileDetail = false;
    mobileDetailError = null;
    update();
  }
}
