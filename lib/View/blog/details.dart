import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/image.dart';

class BlogDetailsScreen extends StatefulWidget {
  const BlogDetailsScreen({super.key});

  @override
  State<BlogDetailsScreen> createState() => _BlogDetailsScreenState();
}

class _BlogDetailsScreenState extends State<BlogDetailsScreen> {

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(50), // Set this height
          child: CustomAppBar(
            title: "title",
          )),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          children: [
            // Article image
            ImageWidget(
              width: size.width,
              height: 257.029,
              radius: 26,
              image: "https://www.forbes.com/advisor/wp-content/uploads/2022/06/How_To_Start_A_Blog_-_article_image.jpg",
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 18),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFE9F6F6),
                borderRadius: BorderRadius.circular(16)
              ),
              child: Row(
                children: [
                  const ImageWidget(
                      width: 50,
                      height: 50,
                      shape: BoxShape.circle,
                      image: "https://cdn.pixabay.com/photo/2018/11/13/22/01/avatar-3814081_1280.png" ),
                  const SizedBox(width: 16,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("محمود ماهر", style: Theme.of(context).textTheme.displaySmall,),
                      const SizedBox(height: 5,),
                      Text("ديسمبر 24, 2024 · 4 دقائق", style: Theme.of(context).textTheme.bodySmall,),
                    ],
                  )
                ],
              ),
            ),
            Align(
              alignment: Get.locale!.languageCode == 'ar' ? Alignment.centerRight : Alignment.centerLeft,
              child: Text(
                "title".tr,
                style: Theme.of(context).textTheme.displaySmall,
              ),
            ),
            const SizedBox(height: 18),
            Text("لوقت مثل الذهب، إذا أردته بشكل صحيح يمنحك نتائج هائلة، يتطلب الأمر  التوازن الجيد بين وقت العمل واللهو، لذلك تحتاج إلى بعض الخطوات التي  تساعدك في إدارة وقتك وإنجاز مهامك الضرورية:",
              style: Theme.of(context).textTheme.bodySmall,),
          ],
        ),
      ),
    );
  }
}
