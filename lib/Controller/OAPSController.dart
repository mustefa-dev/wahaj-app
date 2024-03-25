import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:wahaj/Services/API/oaps.dart';
import 'package:wahaj/models/CustomErrorException.dart';
import 'package:wahaj/models/Oaps.dart';
import 'package:wahaj/models/Pagination.dart';

class OAPSController extends GetxController {
  OapsAPI oapsAPI = OapsAPI();
  List<OapsModal> list = [];
  PaginationModal? paginagtion;

  OAPSController() {
    if (list.isNotEmpty) return;
    getAdsData();
  }

  getAdsData() async {
    await oapsAPI.oaps().then((response) async {
      response.data['data'].forEach((item) {
        list.add(OapsModal.fromJson(item));
      });
      paginagtion = PaginationModal.fromJson(response.data['pagination']);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}