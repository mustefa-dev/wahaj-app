import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:wahaj/l10n/app_localizations.dart';
import 'package:wahaj/models/informationModal.dart';

class CustomSelectField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final List<InformationModal> list;
  final Function()? onChanged;
  const CustomSelectField(
      {super.key,
      required this.controller,
      required this.label,
      required this.list,
        this.hint,
      this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.displaySmall,
        ),
        const SizedBox(
          height: 8,
        ),
        Theme(
          data: Theme.of(context).copyWith(
            canvasColor: Theme.of(context).cardColor,
          ),
          child: DropdownSearch<InformationModal>(
            selectedItem: (controller.text.isNotEmpty && list.isNotEmpty)
                ? list.firstWhere(
                    (element) => element.title == controller.text)
                : null,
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
              splashRadius: 20,
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
            itemAsString: (InformationModal? u) => u!.title,
            items: list,
            onChanged: (value) {
              if (value == null) return;
              controller.text = value.title;
              if (onChanged != null) onChanged!();
            },
            validator: (item) {
              if (item == null || item.title.isEmpty) {
                return "${AppLocalizations.of(context)!.field} $label ${AppLocalizations.of(context)!.isRequired}";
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
