import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:provider/provider.dart';
import 'package:wahaj/Controller/LocaleProvider.dart';
import 'package:wahaj/Theme/constant.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LocaleProvider>(context, listen: true);
    return Container(
      color: Theme.of(context).cardColor,
      child: Column(
        children: [
          ElevatedButton.icon(
            onPressed: () =>
                Provider.of<LocaleProvider>(context, listen: false)
                    .changeLanguage(),
            icon: const Icon(Icons.translate),
            label: Text(provider.locale == const Locale('en')
                ? 'العربية'
                : 'English'),
          ),
          // Section Header
          Padding(
            padding: primaryPadding,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("ourTeacher".tr, style: Theme.of(context).textTheme.displayMedium,),
                Row(
                  children: [
                    Text("viewAll".tr, style: Theme.of(context).textTheme.headlineSmall,),
                    const SizedBox(width: 4,),
                    SvgPicture.asset("assets/svg/arrow.svg"),
                  ],
                ),
              ],
            ),
          ),

          // Section Body
          SizedBox(
            width: MediaQuery.of(context).size.width,
            height: 327,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: List.generate(4, (index) => Container(
                width: 247,
                margin: const EdgeInsets.only(left: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(width: 1, color: const Color(0xFFF4F4F4))
                ),
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Teacher image
                          Container(
                              width: 235.603,
                              height: 157.029,
                            decoration: BoxDecoration(
                              color: (index % 2 == 0) ? Theme.of(context).primaryColor : Theme.of(context).colorScheme.onError,
                              borderRadius: BorderRadius.circular(32),
                              image: const DecorationImage(
                                image: AssetImage("assets/images/graph.png"),
                                alignment: Alignment.center
                              )
                            ),
                            child: Image.asset("assets/images/teacher.png"),
                          ),

                          // Teacher information
                          Padding(
                            padding: const EdgeInsets.only(top: 8.0, bottom: 18),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("lectureTeacher".tr, style: Theme.of(context).textTheme.bodySmall),
                                    Text("فاضل مجید", style: Theme.of(context).textTheme.displaySmall)
                                  ],
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(32),
                                    color: const Color.fromRGBO(253, 138, 2, 0.08)
                                  ),
                                  child: Text("كيمياء", style: Theme.of(context).textTheme.bodyLarge,),
                                )
                              ],
                            ),
                          ),

                          // Lecture information
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('24', style: Theme.of(context).textTheme.bodySmall),
                                  const SizedBox(width: 4,),
                                  SvgPicture.asset("assets/svg/heart.svg", width: 20, height: 20,),
                                ],
                              ),

                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('2س 13د', style: Theme.of(context).textTheme.bodySmall),
                                  const SizedBox(width: 4,),
                                  SvgPicture.asset("assets/svg/clock.svg", width: 20, height: 20,),
                                ],
                              ),

                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text('قبل 3ش', style: Theme.of(context).textTheme.bodySmall),
                                  const SizedBox(width: 4,),
                                  SvgPicture.asset("assets/svg/calendar.svg", width: 20, height: 20,),
                                ],
                              ),
                            ],
                          ),

                          // Subscribe Button
                          Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                            margin: const EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(width: 1, color: Theme.of(context).primaryColor)
                            ),
                            child: Text("subscribe".tr, style: Theme.of(context).textTheme.headlineSmall,),
                          )
                        ],
                      ),
                    ),

                    // Highest rate container
                    Positioned(
                      top: 0,
                      left: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
                        decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.onError,
                            borderRadius: const BorderRadius.only(topLeft: Radius.circular(32), bottomRight: Radius.circular(32))
                        ),
                        child: Text("higherRate".tr, style: Theme.of(context).textTheme.labelLarge!.copyWith(
                          fontSize: 10
                        ),),
                      ),
                    ),
                  ],
                ),
              )),
            ),
          )
        ],
      ),
    );
  }
}
