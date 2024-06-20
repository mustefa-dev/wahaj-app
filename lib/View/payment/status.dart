import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/Models/enum.dart';

class PaymentStatus extends StatelessWidget {
  final PaymentProcessStatus status;
  const PaymentStatus({super.key, required this.status});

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
                const SizedBox(height: 8,),
                Text(status.name.tr, style: Theme.of(context).textTheme.displayMedium,),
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
                Text("failDesc".tr, textAlign: TextAlign.center, style: Theme.of(context).textTheme.displaySmall,)
              ],),

              if(status == PaymentProcessStatus.success) Column(children: [
                SvgPicture.asset("assets/svg/payment_success.svg", width: 200,),
                const SizedBox(height: 20,),
                Text(status.name.tr, style: Theme.of(context).textTheme.displayMedium,),
                Text("successDesc".tr, textAlign: TextAlign.center, style: Theme.of(context).textTheme.displaySmall,)
              ],),

              PrimaryButton(title: 'backToPayment', onTapFun: () {
                Navigator.of(context).pushNamedAndRemoveUntil("/layout",(r) => false);
              })
            ],
          ),
        ),
      ),
    );
  }
}
