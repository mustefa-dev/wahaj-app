import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LecturerCommentsWidget extends StatelessWidget {
  const LecturerCommentsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...List.generate(3, (index) => Padding(
          padding: const EdgeInsets.only(bottom: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Theme.of(context).disabledColor),
                    child: Image.asset("assets/images/avatar2.png", fit: BoxFit.fill,),
                  ),
                  const SizedBox(width: 8,),
                  Text.rich(
                    textAlign: TextAlign.start,
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "حسن احمد ", style: Theme.of(context).textTheme.displaySmall,),
                        TextSpan(
                          text: "قبل ۲ یوم",
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "واو محاضرة ممتازة عاشت ایدج ست مریم",
                    style: Theme.of(context).textTheme.displaySmall,
                  ),

                  Row(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SvgPicture.asset("assets/svg/heart3.svg", color: Theme.of(context).colorScheme.onSurface, width: 18,),
                          const SizedBox(width: 4,),
                          Text(
                            "10",
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ],
                      ),
                      const SizedBox(width: 20,),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SvgPicture.asset("assets/svg/flip_forward.svg", color: Theme.of(context).colorScheme.onSurface, width: 18,),
                          const SizedBox(width: 4,),
                          Text(
                            "10",
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ],
          ),
        )),

        Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          margin: const EdgeInsets.only(top: 24),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: const Color.fromRGBO(9, 153, 151, 0.07),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset("assets/svg/chat.svg",),
              const SizedBox(width: 4,),
              Text(
                "24",
                style: Theme.of(context).textTheme.displaySmall,
              ),
            ],
          ),
        )

      ],
    );
  }
}
