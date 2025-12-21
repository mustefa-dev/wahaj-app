import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/BundlesController.dart';
import 'package:wahaj/View/payment/activationCodeEntry.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/custom/image.dart';

class PaymentOptionsModal extends StatefulWidget {
  final String bundleId;
  final String bundleTitle;
  final String price;
  final String? thumbnailUrl;
  final VoidCallback onPaymentSuccess;

  const PaymentOptionsModal({
    super.key,
    required this.bundleId,
    required this.bundleTitle,
    required this.price,
    this.thumbnailUrl,
    required this.onPaymentSuccess,
  });

  @override
  State<PaymentOptionsModal> createState() => _PaymentOptionsModalState();
}

class _PaymentOptionsModalState extends State<PaymentOptionsModal> {
  final BundlesController bundlesController = Get.find();
  int? selectedMethod;
  bool isLoading = false;
  String? errorMessage;

  final List<_PaymentMethodItem> paymentMethods = [
    _PaymentMethodItem(
      id: PaymentMethod.activationCode,
      title: 'activationCode',
      icon: 'assets/svg/key2.svg',
      description: 'activationCodeDesc',
    ),
    _PaymentMethodItem(
      id: PaymentMethod.zainCash,
      title: 'zainCash',
      icon: 'assets/svg/zain.svg',
      description: 'zainCashDesc',
      isEnabled: false,
    ),
    _PaymentMethodItem(
      id: PaymentMethod.qiCard,
      title: 'qiCard',
      icon: 'assets/svg/bank_card.svg',
      description: 'qiCardDesc',
      isEnabled: false,
    ),
    _PaymentMethodItem(
      id: PaymentMethod.sadad,
      title: 'sadad',
      icon: 'assets/svg/bank_card.svg',
      description: 'sadadDesc',
      isEnabled: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey.shade200,
                    ),
                    child: const Icon(Icons.close, size: 20),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'paymentMethods'.tr,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Subscription Info Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: const Color(0xFF099997).withOpacity(0.07),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.thumbnailUrl != null)
                    ImageWidget(
                      width: 56,
                      height: 56,
                      radius: 12,
                      image: widget.thumbnailUrl!,
                    )
                  else
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Theme.of(context).primaryColor.withOpacity(0.2),
                      ),
                      child: Icon(
                        Icons.school,
                        color: Theme.of(context).primaryColor,
                        size: 28,
                      ),
                    ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'subscriptionInfo'.tr,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.bundleTitle,
                          style: Theme.of(context).textTheme.displaySmall!.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        RichText(
                          text: TextSpan(
                            text: "${'price'.tr} ",
                            style: Theme.of(context).textTheme.bodySmall,
                            children: <TextSpan>[
                              TextSpan(
                                text: widget.price,
                                style: Theme.of(context).textTheme.displaySmall!.copyWith(
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Payment Methods Title
            Text(
              'choosePaymentMethod'.tr,
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 16),

            // Payment Methods List
            ...paymentMethods.map((method) => _buildPaymentMethodItem(method)),

            // Enter Activation Key Link
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () => _navigateToActivationCode(),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/svg/key2.svg',
                      width: 18,
                      height: 18,
                      color: Theme.of(context).primaryColor,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'enterActivationKey'.tr,
                      style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                        color: Theme.of(context).primaryColor,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Error Message
            if (errorMessage != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        errorMessage!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // Pay Button
            const SizedBox(height: 24),
            if (selectedMethod != null)
              isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : PrimaryButton(
                      title: 'payNow',
                      onTapFun: _processPayment,
                    ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodItem(_PaymentMethodItem method) {
    final isSelected = selectedMethod == method.id;
    final isEnabled = method.isEnabled;

    return GestureDetector(
      onTap: () {
        if (isEnabled) {
          setState(() {
            selectedMethod = method.id;
            errorMessage = null;
          });
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            width: isSelected ? 2 : 1,
            color: isSelected
                ? Theme.of(context).primaryColor
                : (isEnabled ? Colors.grey.shade300 : Colors.grey.shade200),
          ),
          color: isSelected
              ? Theme.of(context).primaryColor.withOpacity(0.05)
              : (isEnabled ? null : Colors.grey.shade50),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: isSelected
                    ? Theme.of(context).primaryColor.withOpacity(0.1)
                    : Colors.grey.shade100,
              ),
              child: SvgPicture.asset(
                method.icon,
                color: isSelected
                    ? Theme.of(context).primaryColor
                    : (isEnabled ? Colors.grey.shade600 : Colors.grey.shade400),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        method.title.tr,
                        style: Theme.of(context).textTheme.displaySmall!.copyWith(
                          color: isEnabled ? null : Colors.grey.shade400,
                          fontWeight: isSelected ? FontWeight.w600 : null,
                        ),
                      ),
                      if (!isEnabled) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.grey.shade200,
                          ),
                          child: Text(
                            'comingSoon'.tr,
                            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                              color: Colors.grey.shade500,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    method.description.tr,
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: isEnabled ? null : Colors.grey.shade400,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (isSelected)
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).primaryColor,
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 16,
                ),
              )
            else if (isEnabled)
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300, width: 2),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _navigateToActivationCode() {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (builder) => ActivationCodeEntry(
          bundleId: widget.bundleId,
          bundleTitle: widget.bundleTitle,
          price: widget.price,
          onSuccess: widget.onPaymentSuccess,
        ),
      ),
    );
  }

  Future<void> _processPayment() async {
    if (selectedMethod == null) return;

    // For activation code, navigate to the entry page
    if (selectedMethod == PaymentMethod.activationCode) {
      _navigateToActivationCode();
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await bundlesController.initiatePayment(
        widget.bundleId,
        selectedMethod!,
      );

      if (result['success'] == true) {
        if (result['redirectUrl'] != null) {
          _handleRedirectPayment(result['redirectUrl']);
        } else if (result['billNumber'] != null) {
          _showBillNumber(result['billNumber']);
        } else {
          Navigator.pop(context);
          widget.onPaymentSuccess();
          _showSuccessMessage();
        }
      } else {
        setState(() {
          errorMessage = result['message'] ?? 'paymentFailed'.tr;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void _handleRedirectPayment(String redirectUrl) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('paymentRedirect'.tr),
        content: Text('${'redirectingTo'.tr}: $redirectUrl'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('ok'.tr),
          ),
        ],
      ),
    );
  }

  void _showBillNumber(String billNumber) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('sadadBill'.tr),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('billNumber'.tr),
            const SizedBox(height: 8),
            SelectableText(
              billNumber,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Text('sadadInstructions'.tr),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text('ok'.tr),
          ),
        ],
      ),
    );
  }

  void _showSuccessMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            Text('subscriptionActivated'.tr),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

class _PaymentMethodItem {
  final int id;
  final String title;
  final String icon;
  final String description;
  final bool isEnabled;

  _PaymentMethodItem({
    required this.id,
    required this.title,
    required this.icon,
    required this.description,
    this.isEnabled = true,
  });
}
