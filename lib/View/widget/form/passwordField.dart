import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/View/widget/form/formContainer.dart';

class CustomPasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final String? label;
  final Widget? bottomWidget;
  final bool? confirm;
  const CustomPasswordField(
      {super.key, required this.controller, required this.hint, this.label, this.bottomWidget, this.confirm});

  @override
  State<CustomPasswordField> createState() => _CustomPasswordFieldState();
}

class _CustomPasswordFieldState extends State<CustomPasswordField> {
  bool _obscure = true;
  List<dynamic> validation = [];

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        validation = [
          {
            "title": "passwordLength".tr,
            "value": false
          },
          {
            "title": "passwordDigit".tr,
            "value": false
          },
          {
            "title": "passwordCharacter".tr,
            "value": false
          }
        ];
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldContainer(
            controller: widget.controller,
            obscureText: _obscure,
            label: (widget.label ?? "password").tr,
            hint: widget.hint.tr,
            suffix: GestureDetector(
              child: SvgPicture.asset(
                "assets/svg/eye.svg",
                width: 24,
                height: 24,
                color: Theme.of(context).colorScheme.outline,
                fit: BoxFit.scaleDown,
              ),
              onTap: () {
                setState(() {
                  _obscure = !_obscure;
                });
              },
            ),
            validator: (value) {
              if (value!.isEmpty) {
                return "${"field".tr} ${"password".tr} ${"isRequired".tr}";
              }
              // Validate Password length
              if (value.length >= 8) {
                validation[0]['value'] = true;
              } else {
                validation[0]['value'] = false;
              }

              // Validate if the password contain digit
              if (RegExp(r'^(?=.*?[0-9])').hasMatch(value)) {
                validation[1]['value'] = true;
              } else {
                validation[1]['value'] = false;
              }

              // Validate if the password contain special character
              if (RegExp(r'^(?=.*?[!@#\$&*~])').hasMatch(value)) {
                validation[2]['value'] = true;
              } else {
                validation[2]['value'] = false;
              }

              if (!mounted) return null;

              if(validation.where((element) => element['value'] == false).isNotEmpty) {
                return 'notAValidPassword'.tr;
              }
              return null;
            },
          onChange: (v){
            WidgetsBinding.instance.addPostFrameCallback((_) {
              setState(() {

              });
            });
          },
        ),
        if(widget.bottomWidget != null) Align(alignment: Alignment.bottomLeft ,child: widget.bottomWidget!),
        if(widget.controller.text.isNotEmpty && widget.confirm == null)  ... [Text(
          "passwordShouldHave".tr,
          style: Theme.of(context).textTheme.displaySmall,
        ),
        const SizedBox(
          height: 8,
        ),
        ...List.generate(
            validation.length,
            (index) => Row(
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                          color: validation[index]['value'] as bool == true
                              ? Theme.of(context).colorScheme.onPrimary
                              : Theme.of(context).colorScheme.surface,
                          shape: BoxShape.circle),
                      child: Icon(
                        validation[index]['value'] as bool == true
                            ? Icons.check
                            : Icons.close,
                        color: validation[index]['value'] as bool == true
                            ? Theme.of(context).colorScheme.onSecondary
                            : Theme.of(context).colorScheme.onSurface,
                        size: 12,
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Text(
                      validation[index]['title'],
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                )),
          const SizedBox(
            height: 16,
          )
    ]
      ],
    );
  }
}
