import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/account/stepper/step1.dart';
import 'package:wahaj/View/account/stepper/step2.dart';
import 'package:wahaj/View/account/stepper/step3.dart';
import 'package:wahaj/View/account/widget/accountContainer.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/Models/Stepper.dart';

class CompleteSignUpStepper extends StatefulWidget {
  const CompleteSignUpStepper({super.key});

  @override
  State<CompleteSignUpStepper> createState() => _CompleteSignUpStepperState();
}

class _CompleteSignUpStepperState extends State<CompleteSignUpStepper> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  List<StepModal> steps = [];
  int currentStep = 0;
  bool loading = false;
  String? message;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        steps = [
          StepModal(
              title: "introduceYourself".tr,
              body: FirstStep(form: formKey),
          ),
          StepModal(
              title: "whichGovernorate".tr,
              body: SecondStep(form: formKey)),
          StepModal(
              title: "chooseSchool".tr,
              body: ThirdStep(form: formKey)),
        ];
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AccountContainer(
      title: steps.isNotEmpty ? steps[currentStep].title : "",
      description: "completeSignUpDescription".tr,
      headerWidget: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
            steps.length,
            (index) => Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      margin: const EdgeInsets.symmetric(horizontal: 10),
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
                            3,
                            (i) => Container(
                              width: (i != 0 || i != 3) ? 12 : 3,
                              height: 2,
                              margin: (i != 3)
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
      bottomWidget: Column(
        children: [
          if (message != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Text(
                message!.tr,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ),
          loading ? const Center(child: CircularProgressIndicator.adaptive(),) : PrimaryButton(
              title: "forward".tr,
              onTapFun: () async {
                if(formKey.currentState!.validate()) {
                  final StudentsController studentsController = Get.find();

                  if(currentStep == 0) {
                    if(studentsController.image == null) {
                      setState(() {
                        message = "provideProfileImage";
                      });
                      return;
                    }
                  }

                  if (currentStep == 2) {
                    setState(() {
                      loading = true;
                      message = null;
                    });

                    await studentsController.register().then((value) async {

                      final StudentsController studentController = Get.find();
                      final AuthorizationController authorizationController = Get.find();

                      await authorizationController.initialPreferencesValue().then((v) async {

                        await studentController.fullDetails().then((value) {
                          if(studentController.student != null){
                            authorizationController.clearAccount();
                            Navigator.of(context, rootNavigator: true).pushNamedAndRemoveUntil("/layout", (r)=> false);
                          }
                        });
                      });

                    }).catchError((error) {
                      setState(() {
                        message = error;
                      });
                    }).whenComplete(() {
                      setState(() {
                        loading = false;
                      });
                    });
                  } else {
                    setState(() {
                      currentStep += 1;
                      message = null;
                    });
                  }
                }
              }),
          if(currentStep > 0) Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: GestureDetector(onTap: (){
              if(currentStep > 0) {
                setState(() => currentStep -= 1);
              }
            },child: Text("backToPreviousStep".tr, textAlign: TextAlign.start, style: Theme.of(context).textTheme.labelMedium,)),
          ),

        ],
      ),
    );
  }
}
