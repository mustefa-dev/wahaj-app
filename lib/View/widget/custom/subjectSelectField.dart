import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Models/Subject.dart';

class SubjectSelectListField extends StatefulWidget {
  final Function(Subject?) onChange;
  final List<Subject> list;
  final Subject? selected;
  const SubjectSelectListField({super.key, required this.onChange, required this.list, this.selected});

  @override
  State<SubjectSelectListField> createState() => _SubjectSelectListFieldState();
}

class _SubjectSelectListFieldState extends State<SubjectSelectListField> {
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      width: size.width,
      padding:
      const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
      margin: const EdgeInsets.only(bottom: 25),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border:
          Border.all(width: 0.8, color: Colors.grey.shade300)),
      child: Row(
        children: [
          SizedBox(
              width: size.width * 0.2,
              child: Text(
                "${'subject'.tr} : ",
                textAlign: TextAlign.end,
                style: Theme.of(context).textTheme.displaySmall,
              )),
          if(widget.selected != null) Expanded(
            child: DropdownMenu<Subject>(
              initialSelection: widget.selected!,
              expandedInsets: EdgeInsets.zero,
              controller: controller,
              textStyle: Theme.of(context)
                  .textTheme
                  .headlineSmall!
                  .copyWith(fontSize: 16),
              requestFocusOnTap: true,
              inputDecorationTheme: const InputDecorationTheme(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero),
              onSelected: (Subject? value) {
                widget.onChange(value);
              },
              dropdownMenuEntries: widget.list.map((Subject item) {
                return DropdownMenuEntry<Subject>(
                  value: item,
                  label: Get.locale!.languageCode == 'ar' ? item.nameAR : item.nameEN,
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
