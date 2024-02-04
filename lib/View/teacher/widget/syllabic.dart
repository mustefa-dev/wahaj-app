import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SyllabicWidget extends StatelessWidget {
  const SyllabicWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).disabledColor,
                  border:
                  Border.all(width: 1, color: Colors.grey)),
              child:
              SvgPicture.asset("assets/svg/clock_dash.svg"),
            ),
            const SizedBox(width: 8,),
            Expanded(
              child: Text(
                "سوف یستغرغ منك ۱۹۰ ساعة لتکمیل هذه المنهج بافضل صورة",
                maxLines: 2,
                style: Theme.of(context).textTheme.displaySmall,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16,),
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).disabledColor,
                  border:
                  Border.all(width: 1, color: Colors.grey)),
              child:
              SvgPicture.asset("assets/svg/book2.svg"),
            ),
            const SizedBox(width: 8,),
            Expanded(
              child: Text(
                "سوف نتعلم في هذا المنهاج امور كثيرة وعدة باللغة العربية لكي تكون مستعد للأمتحانات القادمة",
                maxLines: 2,
                style: Theme.of(context).textTheme.displaySmall,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
