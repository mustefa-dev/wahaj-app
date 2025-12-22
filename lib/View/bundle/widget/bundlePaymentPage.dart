import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/BundlesController.dart';
import 'package:wahaj/View/payment/activationCodeEntry.dart';
import 'package:wahaj/View/payment/paymentWebView.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/custom/image.dart';

/// Payment method item model
class BundlePaymentMethodItem {
  final int id;
  final String titleKey;
  final String icon;
  final String descriptionKey;
  final bool isActive;

  const BundlePaymentMethodItem({
    required this.id,
    required this.titleKey,
    required this.icon,
    required this.descriptionKey,
    this.isActive = true,
  });
}

/// Bundle payment page with ZainCash and QiCard support
class BundlePaymentPage extends StatefulWidget {
  final String bundleId;
  final String bundleTitle;
  final String price;
  final String? thumbnailUrl;
  final VoidCallback onPaymentSuccess;

  const BundlePaymentPage({
    super.key,
    required this.bundleId,
    required this.bundleTitle,
    required this.price,
    this.thumbnailUrl,
    required this.onPaymentSuccess,
  });

  @override
  State<BundlePaymentPage> createState() => _BundlePaymentPageState();
}

class _BundlePaymentPageState extends State<BundlePaymentPage> {
  final BundlesController bundlesController = Get.find();
  int? selectedMethodId;
  bool isLoading = false;
  String? errorMessage;
  final TextEditingController phoneController = TextEditingController();

  final List<BundlePaymentMethodItem> paymentMethods = const [
    BundlePaymentMethodItem(
      id: 0, // ActivationCode
      titleKey: 'activationCode',
      icon: 'assets/svg/key2.svg',
      descriptionKey: 'activationCodeDesc',
    ),
    // TODO: Uncomment when ZainCash credentials are ready
    // BundlePaymentMethodItem(
    //   id: 1, // ZainCash
    //   titleKey: 'zainCash',
    //   icon: 'assets/svg/zain.svg',
    //   descriptionKey: 'zainCashDesc',
    // ),
    // BundlePaymentMethodItem(
    //   id: 6, // QiCard
    //   titleKey: 'qiCard',
    //   icon: 'assets/svg/bank_card.svg',
    //   descriptionKey: 'qiCardDesc',
    // ),
  ];

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: SettingProfileAppBar(title: 'paymentMethods'.tr),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Subscription Info Card
              _buildSubscriptionInfoCard(),
              const SizedBox(height: 24),

              // Payment Methods Title
              Text(
                'choosePaymentMethod'.tr,
                style: Theme.of(context).textTheme.displaySmall,
              ),
              const SizedBox(height: 16),

              // Payment Methods List
              ...paymentMethods.map((method) => _buildPaymentMethodItem(method)),

              // Phone Number Input (for ZainCash/QiCard)
              if (selectedMethodId == 1 || selectedMethodId == 6) ...[
                const SizedBox(height: 20),
                _buildPhoneInput(),
              ],

              // Error Message
              if (errorMessage != null) ...[
                const SizedBox(height: 12),
                _buildErrorMessage(),
              ],

              // Pay Button
              const SizedBox(height: 24),
              if (selectedMethodId != null)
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
      ),
    );
  }

  Widget _buildSubscriptionInfoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color(0xFF099997).withValues(alpha: 0.07),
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
                color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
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
    );
  }

  Widget _buildPaymentMethodItem(BundlePaymentMethodItem method) {
    final isSelected = selectedMethodId == method.id;
    final isEnabled = method.isActive;

    return GestureDetector(
      onTap: () {
        if (isEnabled) {
          setState(() {
            selectedMethodId = method.id;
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
              ? Theme.of(context).primaryColor.withValues(alpha: 0.05)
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
                    ? Theme.of(context).primaryColor.withValues(alpha: 0.1)
                    : Colors.grey.shade100,
              ),
              child: SvgPicture.asset(
                method.icon,
                colorFilter: ColorFilter.mode(
                  isSelected
                      ? Theme.of(context).primaryColor
                      : (isEnabled ? Colors.grey.shade600 : Colors.grey.shade400),
                  BlendMode.srcIn,
                ),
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
                        method.titleKey.tr,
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
                    method.descriptionKey.tr,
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

  Widget _buildPhoneInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'phoneNumber'.tr,
          style: Theme.of(context).textTheme.displaySmall,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            hintText: '07XXXXXXXXX',
            prefixIcon: const Icon(Icons.phone),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorMessage() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.1),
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
    );
  }

  Future<void> _processPayment() async {
    if (selectedMethodId == null) return;

    // For activation code, navigate to the entry page
    if (selectedMethodId == 0) {
      final navigator = Navigator.of(context);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (builder) => ActivationCodeEntry(
            bundleId: widget.bundleId,
            bundleTitle: widget.bundleTitle,
            price: widget.price,
            onSuccess: () {
              // Pop all payment screens back to bundle detail
              navigator.pop(); // Pop ActivationCodeEntry
              navigator.pop(); // Pop BundlePaymentPage
              // Refresh bundle detail
              widget.onPaymentSuccess();
            },
          ),
        ),
      );
      return;
    }

    // Validate phone number for ZainCash/QiCard
    if ((selectedMethodId == 1 || selectedMethodId == 6) && phoneController.text.isEmpty) {
      setState(() {
        errorMessage = 'phoneNumberRequired'.tr;
      });
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await bundlesController.initiatePayment(
        widget.bundleId,
        selectedMethodId!,
        phoneNumber: phoneController.text.isNotEmpty ? phoneController.text : null,
      );

      if (result['success'] == true) {
        // Check if there's a redirect URL (for ZainCash/QiCard)
        if (result['redirectUrl'] != null) {
          final redirectUrl = result['redirectUrl'] as String;
          await _handleRedirectPayment(redirectUrl);
        } else {
          // Payment was instant (like test mode)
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

  Future<void> _handleRedirectPayment(String redirectUrl) async {
    // Get payment method name for title
    String title = 'payment'.tr;
    if (selectedMethodId == 1) {
      title = 'zainCash'.tr;
    } else if (selectedMethodId == 6) {
      title = 'qiCard'.tr;
    }

    // Navigate to WebView payment page
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (builder) => PaymentWebViewPage(
          paymentUrl: redirectUrl,
          title: title,
          onPaymentComplete: (success) {
            if (success) {
              Navigator.pop(context); // Close payment options page
              widget.onPaymentSuccess(); // Refresh bundle detail
            }
          },
        ),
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
