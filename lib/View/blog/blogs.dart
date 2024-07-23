import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/View/blog/details.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';
import 'package:wahaj/View/widget/custom/image.dart';

class BlogsScreen extends StatefulWidget {
  const BlogsScreen({super.key});

  @override
  State<BlogsScreen> createState() => _BlogsScreenState();
}

class _BlogsScreenState extends State<BlogsScreen> {

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(160), // Set this height
          child: SettingProfileAppBar(
            title: "articles",
          )),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Text(
              "articlesDescription".tr,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 30,),
            Align(
              alignment: Get.locale!.languageCode == 'ar' ? Alignment.centerRight : Alignment.centerLeft,
              child: Text(
                "recentArticles".tr,
                style: Theme.of(context).textTheme.displaySmall,
              ),
            ),
            const SizedBox(height: 18),
            ...List.generate(4, (index) => GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (builder) => const BlogDetailsScreen()));
              },
              child: Container(
                width: size.width,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(
                        width: 1,
                        color: Theme.of(context).brightness == Brightness.light
                            ? const Color(0xFFF4F4F4)
                            : Colors.grey.shade700)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    // Article image
                    ImageWidget(
                      width: size.width,
                      height: 257.029,
                      radius: 26,
                      image: "https://www.forbes.com/advisor/wp-content/uploads/2022/06/How_To_Start_A_Blog_-_article_image.jpg",
                    ),
                    const SizedBox(height: 18),
                    // Title information
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 10),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              color: const Color(0xFFE9F6F6)),
                          child: Text(
                            "Category",
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium,
                          ),
                        ),
                        Text("ديسمبر 24, 2024", style: Theme.of(context).textTheme.headlineSmall,)
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text("title".tr,
                        style: Theme.of(context)
                            .textTheme
                            .displayMedium),
                    const SizedBox(height: 16),
                    Text("لوقت مثل الذهب، إذا أردته بشكل صحيح يمنحك نتائج هائلة، يتطلب الأمر  التوازن الجيد بين وقت العمل واللهو، لذلك تحتاج إلى بعض الخطوات التي  تساعدك في إدارة وقتك وإنجاز مهامك الضرورية:",
                    style: Theme.of(context).textTheme.bodySmall,),
                    const SizedBox(height: 16),
                    const Row(
                      children: [
                        ImageWidget(
                          width: 30,
                          height: 30,
                          shape: BoxShape.circle,
                          image: "https://cdn.pixabay.com/photo/2018/11/13/22/01/avatar-3814081_1280.png" ),
                        SizedBox(width: 10,),
                        Text("محمود ماهر")
                      ],
                    )
                  ],
                ),
              ),
            )).toList()

          ],
        ),
      ),
    );
  }
}
