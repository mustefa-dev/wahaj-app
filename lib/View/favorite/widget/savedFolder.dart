import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class SavedFolders extends StatelessWidget {
  final bool? ministries;
  const SavedFolders({super.key, this.ministries});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
          3,
              (index) => Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(
                  vertical: 14, horizontal: 12),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                  border: Border.all(
                      width: 1, color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(24)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 25,
                        height: 25,
                        child: SvgPicture.asset("assets/svg/pdf.svg"),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            "المعادلات الكيميائية",
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall,
                          ),
                          Text(
                            "تم تنزیلها من قبل",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(width: 1, color: Colors.grey.shade400)
                            ),
                            child: Row(
                              children: [
                                SvgPicture.asset("assets/svg/book.svg", color: Theme.of(context).primaryColor, width: 20,),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 5.0),
                                  child: Text("academicYear".tr, style: Theme.of(context).textTheme.bodySmall,),
                                ),
                                Text("2018-2019", style: Theme.of(context).textTheme.headlineSmall,),
                              ],
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                  Container(
                    height: 40,
                    width: 40,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            width: 1,
                            color:
                            Theme.of(context).disabledColor)),
                    child: SvgPicture.asset(
                      "assets/svg/saved.svg",
                      width: 18,
                      color: Theme.of(context).primaryColor,
                    ),
                  )
                ],
              ))),
    );
  }
}
