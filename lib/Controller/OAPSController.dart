import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:wahaj/Services/API/oaps.dart';
import 'package:wahaj/Models/Oaps.dart';
import 'package:wahaj/Models/Pagination.dart';

class OAPSController extends GetxController {
  OapsAPI oapsAPI = OapsAPI();
  List<OapsModal> list = [];
  PaginationModal? paginagtion;
  bool hasError = false;

  OAPSController() {
    if (list.isNotEmpty) return;
    getAdsData();
  }

  getAdsData() async {
    hasError = false;
    try {
      final response = await oapsAPI.oaps();
      final data = response.data;

      if (data != null && data['data'] != null) {
        final items = data['data'] as List;
        for (var item in items) {
          // Avoid duplicates when loading more
          final oap = OapsModal.fromJson(item);
          if (!list.any((existing) => existing.id == oap.id)) {
            list.add(oap);
          }
        }
      }

      if (data != null && data['pagination'] != null) {
        paginagtion = PaginationModal.fromJson(data['pagination']);
      }
    } catch (e) {
      hasError = true;
      print('OAPSController error: $e');
    }
  }
}
