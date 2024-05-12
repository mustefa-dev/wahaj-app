import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/Models/Information.dart';

class CustomSelectField extends StatelessWidget {
  final Information? selected;
  final String? label;
  final String? hint;
  final List<Information> list;
  final Function(Information)? onChanged;
  const CustomSelectField(
      {super.key, this.selected, this.label,
      required this.list,
        this.hint,
      this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if(label != null) Text(
          label!,
          style: Theme.of(context).textTheme.displaySmall,
        ),
        const SizedBox(
          height: 8,
        ),
        Theme(
          data: Theme.of(context).copyWith(
            canvasColor: Theme.of(context).cardColor,
          ),
          child: DropdownSearch<Information>(
            selectedItem: selected,
            popupProps: const PopupProps.menu(
                showSelectedItems: true, showSearchBox: false),
            compareFn: (item1, item2) => (item1 == item2),
            dropdownDecoratorProps: DropDownDecoratorProps(
              dropdownSearchDecoration: InputDecoration(
                alignLabelWithHint: false,
                isDense: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: BorderSide(
                      color: Theme.of(context).colorScheme.outline, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                  BorderSide(color: Theme.of(context).primaryColor, width: 1),
                  borderRadius: BorderRadius.circular(40),
                ),
                hintText: hint,
                hintStyle: Theme.of(context).textTheme.bodySmall,
                errorStyle: Theme.of(context).textTheme.labelSmall,
                floatingLabelAlignment: FloatingLabelAlignment.start,
                floatingLabelBehavior: FloatingLabelBehavior.auto,
              ),
              baseStyle: Theme.of(context).textTheme.displaySmall,
            ),
            dropdownButtonProps: DropdownButtonProps(
              alignment: Alignment.center,
              splashRadius: 20,
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
            itemAsString: (Information? u) => u!.title,
            items: list,
            onChanged: (value) {
              if (value == null) return;
              if (onChanged != null) onChanged!(value);
            },
            validator: (item) {
              if (item == null || item.title.isEmpty) {
                return "${"field".tr} $label ${"isRequired".tr}";
              }
              return null;
            },
          ),
        ),
        const SizedBox(
          height: 16,
        ),
      ],
    );
  }
}
