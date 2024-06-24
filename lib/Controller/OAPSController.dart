import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:wahaj/Services/API/oaps.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Models/Oaps.dart';
import 'package:wahaj/Models/Pagination.dart';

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
      // list.add(OapsModal(
      //     id: "id",
      //     buttonTextEN: "buttonTextEN",
      //     buttonTextAR: "buttonTextAR",
      //     url: "url",
      //     image:
      //         "https://images.news18.com/ibnlive/uploads/2024/06/happy-fathers-day-2024-wishes-quotes-messages-2024-06-f1e157131d75f2eefc9952092fda98f1.jpg?impolicy=website&width=640&height=480",
      //     status: "status",
      //     createdAt: "createdAt",
      //     updatedAt: "updatedAt"));
      paginagtion = PaginationModal.fromJson(response.data['pagination']);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}
