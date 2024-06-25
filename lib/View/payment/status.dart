import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/Controller/SubscriptionsController.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/Models/enum.dart';

class PaymentStatus extends StatefulWidget {
  final String code;
  const PaymentStatus({super.key, required this.code});

  @override
  State<PaymentStatus> createState() => _PaymentStatusState();
}

class _PaymentStatusState extends State<PaymentStatus> {
  final SubscriptionsController subscriptionsController = Get.find();
  PaymentProcessStatus status = PaymentProcessStatus.inProgress;
  String? message;

  requestSubscription() async {
    await subscriptionsController.subscribe(widget.code).then((value) {

      setState(() {
        status = PaymentProcessStatus.success;
      });
    }).catchError((e) {
      setState(() {
        status = PaymentProcessStatus.fail;
        message = e;
      });
    }).whecComplete(() {
    });
  }

  @override
  void initState() {
    requestSubscription();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(),

              if(status == PaymentProcessStatus.inProgress) Column(children: [
                const CircularProgressIndicator.adaptive(),
                const SizedBox(height: 20,),
                Text(status.name.tr, style: Theme.of(context).textTheme.displayMedium,),
                const SizedBox(height: 20,),
                Text("inProgressDesc".tr, textAlign: TextAlign.center, style: Theme.of(context).textTheme.displaySmall,)
              ],),

              if(status == PaymentProcessStatus.fail) Column(children: [
                Container(
                  width: 50,
                  height: 50,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).colorScheme.error.withOpacity(0.07)
                  ),
                  child: Icon(Icons.close, color: Theme.of(context).colorScheme.error, size: 25,),
                ),
                Text(status.name.tr, style: Theme.of(context).textTheme.displayMedium,),
                const SizedBox(height: 20,),
                Text(message!, textAlign: TextAlign.center, style: Theme.of(context).textTheme.displaySmall,)
              ],),

              if(status == PaymentProcessStatus.success) Column(children: [
                SvgPicture.asset("assets/svg/payment_success.svg", width: 200,),
                const SizedBox(height: 20,),
                Text(status.name.tr, style: Theme.of(context).textTheme.displayMedium,),
                const SizedBox(height: 10,),
                Text("successDesc".tr, textAlign: TextAlign.center, style: Theme.of(context).textTheme.displaySmall,)
              ],),

              if(status != PaymentProcessStatus.inProgress) PrimaryButton(
                  title:status == PaymentProcessStatus.fail ? 'backToPayment' : 'done', onTapFun: () async {
                    if(status == PaymentProcessStatus.fail) {
                      Navigator.pop(context);
                    } else {
                      final StudentsController studentController = Get.find();
                      await studentController.fullDetails(true).then((value) {
                        Navigator.of(context).pushNamedAndRemoveUntil("/layout",(r) => false);
                      });
                    }
              }) else const SizedBox()
            ],
          ),
        ),
      ),
    );
  }
}
