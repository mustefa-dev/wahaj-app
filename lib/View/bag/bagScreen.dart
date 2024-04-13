import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';

class BagScreen extends StatefulWidget {
  const BagScreen({super.key});

  @override
  State<BagScreen> createState() => _BagScreenState();
}

class _BagScreenState extends State<BagScreen> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: CustomAppBar(
          title: "bag".tr,
          showMenu: true,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12.0),
        child: Column(children: [
          Container(
            width: size.width,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(width: 0.8, color: Colors.grey.shade300)),
            child: Row(
              children: [
                SizedBox(
                    width: size.width * 0.4,
                    child: Text(
                      "${'subject'.tr} : ",
                      textAlign: TextAlign.end,
                      style: Theme.of(context).textTheme.displaySmall,
                    )),
                Expanded(
                  child: DropdownMenu<String>(
                    initialSelection: 'العربي',
                    width: size.width * 0.4,
                    expandedInsets: EdgeInsets.zero,
                    controller: controller,
                    textStyle: Theme.of(context).textTheme.headlineSmall!.copyWith(
                      fontSize: 16
                    ),
                    requestFocusOnTap: true,
                    inputDecorationTheme: const InputDecorationTheme(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero),
                    onSelected: (String? title) {
                      setState(() {
                        controller.text = title!;
                      });
                    },
                    dropdownMenuEntries: ['العربي', 'الرياضيات']
                        .map((String item) {
                      return DropdownMenuEntry<String>(
                        value: item,
                        label: item,
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          ...List.generate(
              3,
              (index) => Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 12),
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            width: 0.8, color: Colors.grey.shade300)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/avatar.png",
                              width: 75,
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "احمد علي محمد",
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                                const SizedBox(
                                  height: 8,
                                ),
                                Row(
                                  children: [
                                    Text(
                                      "${"subject".tr}: ",
                                      style:
                                          Theme.of(context).textTheme.bodySmall,
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      controller.text,
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineSmall,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 3, horizontal: 15),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                      width: 1, color: Colors.grey.shade400)),
                              child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      "subscribed".tr,
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineSmall,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    SvgPicture.asset(
                                      "assets/svg/checkmark.svg",
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ]),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child: Text(
                                "subscriptionEnd".tr,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  "remainingDays".tr,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Text(
                                  "16",
                                  style:
                                      Theme.of(context).textTheme.headlineSmall,
                                ),
                              ],
                            ),
                          ],
                        )
                      ],
                    ),
                  )),
        ]),
      ),
    );
  }
}
