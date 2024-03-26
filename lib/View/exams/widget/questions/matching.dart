import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MatchingQuestion extends StatefulWidget {
  const MatchingQuestion({super.key});

  @override
  State<MatchingQuestion> createState() => _MatchingQuestionState();
}

class _MatchingQuestionState extends State<MatchingQuestion> {
  final TextEditingController controller = TextEditingController();
  List<Color> colors = [
    const Color(0xFFE6624E),
    const Color(0xFF99B6FF),
    const Color(0xFF6ECED5),
    const Color(0xFFFBBD67),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
            "قم بمطابقة بداية كل جملة مع نهايتها الصحيحه عن طريق اختيار حرف الاجابة المناسبة",
            textAlign: TextAlign.start,
            style: Theme.of(context)
                .textTheme
                .displayMedium!
                .copyWith(fontSize: 19)),
        const SizedBox(
          height: 25,
        ),
        ...List.generate(
            3,
            (index) => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: size.width * 0.65,
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                          border: Border.all(
                              width: 1,
                              color: Theme.of(context).disabledColor)),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 12),
                            child: Text(
                              "متى الثورة الفرنسية؟",
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                          ),
                          Expanded(
                            child: DropdownMenu<String>(
                              controller: controller,
                              trailingIcon:
                                  SvgPicture.asset("assets/svg/down.svg"),
                              leadingIcon: controller.text.isEmpty ? null : Container(
                                width: 8,
                                height: 8,
                                margin: const EdgeInsets.symmetric(vertical: 6),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Theme.of(context).primaryColor.withOpacity(0.1)),
                                child: Icon(Icons.question_mark_outlined, size: 16, color: Theme.of(context).primaryColor, weight: 0.3,),
                              ),
                              inputDecorationTheme: InputDecorationTheme(
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(0.0),
                                    borderSide: BorderSide(
                                        color: Theme.of(context).disabledColor,
                                        width: 1),
                                  ),
                                  constraints: const BoxConstraints(
                                    maxWidth: 90,
                                  )),
                              onSelected: (String? title) {
                                setState(() {
                                  controller.text = title!;
                                });
                              },
                              dropdownMenuEntries: List.generate(
                                  3,
                                  (index) => const DropdownMenuEntry(
                                      value: 'A', label: 'A')),
                            ),
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: size.width * 0.25,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(
                            width: 1,
                            color: colors[index],
                          )),
                      child: Row(
                        children: [
                          Container(
                            width: 25,
                            height: 25,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: colors[index].withOpacity(0.1)),
                            child: Text(
                              "A",
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall!
                                  .copyWith(
                                    color: colors[index],
                                  ),
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(
                            "1799",
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ],
                      ),
                    )
                  ],
                )),
      ],
    );
  }
}
