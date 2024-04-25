import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<Color> colors = [
    const Color(0xFFE6624E),
    const Color(0xFF99B6FF),
    const Color(0xFF6ECED5),
    const Color(0xFFFBBD67),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size(MediaQuery.of(context).size.width, 140),
          child: const CustomAppBar(title: 'notifications')
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          children: List.generate(4, (index) => Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colors[index].withOpacity(0.07),
                      borderRadius: BorderRadius.circular(16)
                    ),
                    child: SvgPicture.asset("assets/svg/bronze.svg"),
                  ),
                  const SizedBox(width: 15,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("اشتركت بالاشتراك 12 استاذ", style: Theme.of(context).textTheme.displaySmall,),
                            Text("3 ايام", style: Theme.of(context).textTheme.bodySmall,),
                          ],
                        ),
                        Text("قمت بالاشتراك بالاشتراك مع 12 استاذ الان تستطيع مشاهدة محتوى حصري", style: Theme.of(context).textTheme.bodySmall,)
                      ],
                    ),
                  )
                ],
              ),
              Divider(color: Colors.grey.shade300, height: 30,)
            ],
          )),
        ),
      ),
    );
  }
}
