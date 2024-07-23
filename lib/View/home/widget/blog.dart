import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/View/blog/details.dart';
import 'package:wahaj/View/widget/custom/image.dart';

class RecentBlogsWidget extends StatefulWidget {
  const RecentBlogsWidget({super.key});

  @override
  State<RecentBlogsWidget> createState() => _RecentBlogsWidgetState();
}

class _RecentBlogsWidgetState extends State<RecentBlogsWidget> {

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: 12, vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "articles".tr,
                style: Theme.of(context).textTheme.displayMedium,
              ),
              GestureDetector(
                onTap: () {
                  Navigator.of(context, rootNavigator: true)
                      .pushNamed(
                    "/blogScreen",
                  );
                },
                child: Row(
                  children: [
                    Text(
                      "viewAll".tr,
                      style:
                      Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(
                      width: 4,
                    ),
                    Transform.flip(
                      flipX: (Get.locale!.languageCode == "en"),
                      child:
                      SvgPicture.asset("assets/svg/arrow.svg"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: List.generate(4, (index) => Container(
              width: 247,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              margin: EdgeInsets.only(
                  left: Get.locale!.languageCode == 'en' ? 16 : 0,
                  right: Get.locale!.languageCode == 'ar' ? 16 : 0),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(
                      width: 1,
                      color: Theme.of(context).brightness == Brightness.light
                          ? const Color(0xFFF4F4F4)
                          : Colors.grey.shade700)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Article image
                  const ImageWidget(
                    width: 235.603,
                    height: 157.029,
                    radius: 30,
                    image: "https://www.forbes.com/advisor/wp-content/uploads/2022/06/How_To_Start_A_Blog_-_article_image.jpg",
                  ),

                  // Title information
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0, bottom: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("title".tr,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 8),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(32),
                              color: const Color.fromRGBO(253, 138, 2, 0.08)),
                          child: Text(
                            "Category",
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge!
                                .copyWith(fontSize: 10),
                          ),
                        )
                      ],
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (builder) => const BlogDetailsScreen()));
                    },
                    child: Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 6),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                          color: Theme.of(context)
                              .primaryColor
                              .withOpacity(0.05),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                              width: 1,
                              color: Theme.of(context).primaryColor)),
                      child: Text(
                        "read".tr,
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall!
                            .copyWith(fontWeight: FontWeight.normal),
                      ),
                    ),
                  ),
                ],
              ),
            )),
          ),
        ),
      ],
    );
  }
}
