import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wahaj/View/widget/form/formContainer.dart';
import 'package:wahaj/l10n/app_localizations.dart';

class CustomPasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final Widget? bottomWidget;
  final bool? confirm;
  const CustomPasswordField(
      {super.key, required this.controller, required this.hint, this.bottomWidget, this.confirm});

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
            "title": AppLocalizations.of(context)!.passwordLength,
            "value": false
          },
          {
            "title": AppLocalizations.of(context)!.passwordDigit,
            "value": false
          },
          {
            "title": AppLocalizations.of(context)!.passwordCharacter,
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
            label: AppLocalizations.of(context)!.password,
            hint: widget.hint,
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
                return '${AppLocalizations.of(context)!.field} ${AppLocalizations.of(context)!.password} ${AppLocalizations.of(context)!.isRequired}';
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

              if (value != "password@123") {
                return AppLocalizations.of(context)!.passwordIsNotCorrect;
              }

              if (!mounted) return null;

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
          AppLocalizations.of(context)!.passwordShouldHave,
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
