import 'package:flutter/material.dart';
import 'package:wahaj/View/account/stepper/step1.dart';
import 'package:wahaj/View/account/stepper/step2.dart';
import 'package:wahaj/View/account/stepper/step3.dart';
import 'package:wahaj/View/account/widget/accountContainer.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/l10n/app_localizations.dart';
import 'package:wahaj/models/stepper.dart';

class CompleteSignUpStepper extends StatefulWidget {
  const CompleteSignUpStepper({super.key});

  @override
  State<CompleteSignUpStepper> createState() => _CompleteSignUpStepperState();
}

class _CompleteSignUpStepperState extends State<CompleteSignUpStepper> {
  int currentStep = 0;
  List<StepModal> steps = [];

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        steps = [
          StepModal(
              title: AppLocalizations.of(context)!.introduceYourself,
              body: const FirstStep()),
          StepModal(
              title: AppLocalizations.of(context)!.whichGovernorate,
              body: const SecondStep()),
          StepModal(
              title: AppLocalizations.of(context)!.chooseSchool,
              body: const ThirdStep()),
        ];
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AccountContainer(
      title: steps.isNotEmpty ? steps[currentStep].title : "",
      description: AppLocalizations.of(context)!.completeSignUpDescription,
      headerWidget: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
            steps.length,
            (index) => Row(
                  children: [
                    Container(
                      width: 45,
                      height: 45,
                      alignment: Alignment.center,
                      margin: const EdgeInsets.symmetric(horizontal: 15),
                      padding: const EdgeInsets.only(top: 2),
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: currentStep >= index
                              ? Theme.of(context).colorScheme.secondary
                              : Colors.transparent,
                          border: Border.all(
                              width: 1,
                              color: Theme.of(context).disabledColor)),
                      child: currentStep > index
                          ? const Icon(
                              Icons.check,
                              color: Colors.white,
                            )
                          : Text(
                              (index + 1).toString(),
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall!
                                  .copyWith(
                                      fontWeight: FontWeight.w800,
                                      color: currentStep >= index
                                          ? Colors.white
                                          : Theme.of(context)
                                              .colorScheme
                                              .primary),
                            ),
                    ),
                    if (index != 2) ...[
                      if (currentStep > index)
                        Container(
                          width: 70,
                          height: 2,
                          margin: const EdgeInsets.only(left: 3),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: const Color(0xFFDFDFDF)),
                        )
                      else
                        Row(
                          children: List.generate(
                            5,
                            (i) => Container(
                              width: (i != 0 || i != 4) ? 12 : 3,
                              height: 2,
                              margin: (i != 4)
                                  ? const EdgeInsets.only(left: 3)
                                  : EdgeInsets.zero,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: const Color(0xFFDFDFDF)),
                            ),
                          ),
                        )
                    ]
                  ],
                )),
      ),
      body: steps.isNotEmpty ? steps[currentStep].body : const SizedBox(),
      bottomWidget: PrimaryButton(
          title: AppLocalizations.of(context)!.forward,
          onTapFun: () {
            if (currentStep == 2) {
            } else {
              setState(() => currentStep += 1);
            }
          }),
    );
  }
}
