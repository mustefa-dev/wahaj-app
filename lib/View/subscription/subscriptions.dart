import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:wahaj/View/widget/appbars/appbarNoBG.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/models/SubscriptionModal.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  int expanded = 0;
  final List<SubscriptionModal> _data = [
    SubscriptionModal(
      id: 1,
      title: 'الحزمة المميزة',
      description: 'اشتراك مع 7 اساتذة',
      price: '24,000',
      features: [
        'جميع محاضرات الخاصة بالاساتذة المختارين',
        ' جميع الملازم الخاصة بالاساتذة المختارين',
        'التعليق على جميع المحاضرات الخاصة بالاستاذة',
        'المشاركة في اختبارات المواد المختارة فقط',
        'المشاركة في تحديات بنك المعلومات فقط'
      ],
    ),
    SubscriptionModal(
      id: 2,
      title: 'الحزمة العادية',
      description: 'أشترك مع أستاذك المفضل',
      price: '10,000',
      features: [
        'جميع محاضرات الأستاذ ',
        'جميع ملازم الأستاذ',
        'التعليق على محاضرات الأستاذ ',
        'المشاركة في اختبارات المادة المختارة فقط',
      ],
    ),
    SubscriptionModal(
      id: 3,
      title: 'الحزمة الشاملة ',
      description: 'أشترك مع أستاذك المفضل',
      price: '5,000',
      features: [
        'وصول شامل لجميع الاساتذة والمحاضرات',
        'وصول شامل لجميع ملازم الاساتذة',
        'التعليق على جميع المحاظرات',
        'المشاركة في جميع اختبارات المواد',
        'المشاركة في جميع التحديات'
      ],
    )
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: CustomAppBarWithNoBackground(
          title: 'subscription',
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: 0,
            child: Container(
              height: 200,
              width: size.width,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(color: Theme.of(context).primaryColor),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Text(
                                "superiorityWahaj".tr,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .displayMedium!
                                    .copyWith(color: Colors.white),
                              ),
                            ),
                            Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: Theme.of(context)
                                        .colorScheme
                                        .secondary),
                                child: Text(
                                  "distinctive".tr,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall!
                                      .copyWith(
                                          color: Colors.white, fontSize: 15),
                                ))
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Text(
                          "superiorityWahajDesc".tr,
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(
                                color: Colors.white,
                              ),
                        )
                      ],
                    ),
                  ),
                  Image.asset(
                    "assets/images/subscription.png",
                    height: 300,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 180,
            child: SizedBox(
              height: size.height,
              width: size.width,
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  children: _data.map((SubscriptionModal item) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          expanded = item.id;
                        });
                      },
                      child: Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.only(bottom: 10),
                            margin: const EdgeInsets.only(top: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    width: (expanded == item.id) ? 1.5 : 1,
                                    color: (expanded == item.id)
                                        ? (item.id == 1)
                                            ? Theme.of(context)
                                                .colorScheme
                                                .secondary
                                            : Theme.of(context).primaryColor
                                        : Colors.grey.shade300),
                                color: Colors.white),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 14.0),
                                      child: Column(
                                        children: [
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          Text(
                                            item.title,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall!
                                                .copyWith(
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 16),
                                          ),
                                          SizedBox(
                                            width: 120,
                                            child: Divider(
                                              thickness: 0.4,
                                              color: Colors.grey.shade300,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (_data.indexOf(item) == 0)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 4),
                                        decoration: const BoxDecoration(
                                            gradient: LinearGradient(colors: [
                                              Color(0xFFF9A83D),
                                              Color(0xFFFF9000)
                                            ]),
                                            borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(20),
                                                bottomRight:
                                                    Radius.circular(20))),
                                        child: Text(
                                          "premiumSubscription".tr,
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall!
                                              .copyWith(fontSize: 15),
                                        ),
                                      )
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14.0, vertical: 4),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        item.description,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall,
                                      ),
                                      RichText(
                                        textDirection: TextDirection.rtl,
                                        text: TextSpan(
                                          children: <TextSpan>[
                                            TextSpan(
                                                text: "${item.price} ",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .headlineMedium!
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 20)),
                                            TextSpan(
                                                text: 'IQD',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge!
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: 16)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (expanded == item.id)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 12.0),
                                          child: Text(
                                            "whatYouWillGet".tr,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall!
                                                .copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 16),
                                          ),
                                        ),
                                        ...item.features.map((e) => Padding(
                                              padding: const EdgeInsets.only(
                                                  bottom: 4.0),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.check,
                                                    color: Theme.of(context)
                                                        .primaryColor,
                                                    size: 16,
                                                  ),
                                                  const SizedBox(
                                                    width: 8,
                                                  ),
                                                  Text(
                                                    e,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodySmall,
                                                  )
                                                ],
                                              ),
                                            ))
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          if (expanded == item.id && item.id != 1)
                            Positioned(
                              top: 0,
                              left: 0,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Theme.of(context).primaryColor),
                                child: const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                            )
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
          Positioned(
              bottom: 22,
              right: 12,
              left: 12,
              child: PrimaryButton(title: 'subscribeNow', onTapFun: () {}))
        ],
      ),
    );
  }
}
