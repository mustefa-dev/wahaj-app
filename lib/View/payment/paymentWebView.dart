import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// WebView page for ZainCash/QiCard payment
/// Opens payment URL in-app and detects success/failure
class PaymentWebViewPage extends StatefulWidget {
  final String paymentUrl;
  final String title;
  final Function(bool success) onPaymentComplete;

  const PaymentWebViewPage({
    super.key,
    required this.paymentUrl,
    required this.title,
    required this.onPaymentComplete,
  });

  @override
  State<PaymentWebViewPage> createState() => _PaymentWebViewPageState();
}

class _PaymentWebViewPageState extends State<PaymentWebViewPage> {
  late final WebViewController _controller;
  bool _isLoading = true;
  int _loadingProgress = 0;

  @override
  void initState() {
    super.initState();
    _initWebView();
  }

  void _initWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            setState(() {
              _loadingProgress = progress;
            });
          },
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _isLoading = false;
            });
            // Check for payment completion
            _checkPaymentStatus(url);
          },
          onNavigationRequest: (NavigationRequest request) {
            final url = request.url.toLowerCase();

            // Check if this is a callback/redirect URL indicating payment result
            if (_isPaymentCallback(url)) {
              _handlePaymentCallback(url);
              return NavigationDecision.prevent;
            }

            return NavigationDecision.navigate;
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint('WebView error: ${error.description}');
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.paymentUrl));
  }

  /// Check if URL is a payment callback
  bool _isPaymentCallback(String url) {
    // Common callback patterns for payment gateways
    return url.contains('callback') ||
        url.contains('success') ||
        url.contains('failed') ||
        url.contains('cancel') ||
        url.contains('complete') ||
        url.contains('return') ||
        url.contains('wahaj') || // App deep link
        url.contains('status=');
  }

  /// Check payment status from URL
  void _checkPaymentStatus(String url) {
    final lowerUrl = url.toLowerCase();

    // Success patterns
    if (lowerUrl.contains('success=true') ||
        lowerUrl.contains('status=success') ||
        lowerUrl.contains('status=completed') ||
        lowerUrl.contains('payment_success') ||
        lowerUrl.contains('paid=true')) {
      _handlePaymentSuccess();
    }
    // Failure patterns
    else if (lowerUrl.contains('success=false') ||
        lowerUrl.contains('status=failed') ||
        lowerUrl.contains('status=cancelled') ||
        lowerUrl.contains('payment_failed') ||
        lowerUrl.contains('error=')) {
      _handlePaymentFailure();
    }
  }

  /// Handle callback URL
  void _handlePaymentCallback(String url) {
    final lowerUrl = url.toLowerCase();

    if (lowerUrl.contains('success') ||
        lowerUrl.contains('complete') ||
        lowerUrl.contains('paid')) {
      _handlePaymentSuccess();
    } else if (lowerUrl.contains('fail') ||
               lowerUrl.contains('cancel') ||
               lowerUrl.contains('error')) {
      _handlePaymentFailure();
    }
  }

  void _handlePaymentSuccess() {
    widget.onPaymentComplete(true);
    Navigator.pop(context);
    _showResultDialog(true);
  }

  void _handlePaymentFailure() {
    widget.onPaymentComplete(false);
    Navigator.pop(context);
    _showResultDialog(false);
  }

  void _showResultDialog(bool success) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        icon: Icon(
          success ? Icons.check_circle : Icons.error,
          color: success ? Colors.green : Colors.red,
          size: 64,
        ),
        title: Text(
          success ? 'paymentSuccess'.tr : 'paymentFailed'.tr,
          textAlign: TextAlign.center,
        ),
        content: Text(
          success ? 'subscriptionActivated'.tr : 'paymentFailedDesc'.tr,
          textAlign: TextAlign.center,
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: success ? Colors.green : Theme.of(context).primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'done'.tr,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<bool> _onWillPop() async {
    if (await _controller.canGoBack()) {
      _controller.goBack();
      return false;
    }

    // Confirm exit
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('cancelPayment'.tr),
        content: Text('cancelPaymentConfirm'.tr),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('no'.tr),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: Text(
              'yes'.tr,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );

    return shouldExit ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
          backgroundColor: Theme.of(context).primaryColor,
          foregroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () async {
              if (await _onWillPop()) {
                Navigator.pop(context);
              }
            },
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                _controller.reload();
              },
            ),
          ],
        ),
        body: Stack(
          children: [
            WebViewWidget(controller: _controller),
            if (_isLoading)
              Column(
                children: [
                  LinearProgressIndicator(
                    value: _loadingProgress / 100,
                    backgroundColor: Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Theme.of(context).primaryColor,
                    ),
                  ),
                ],
              ),
          ],
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            child: Row(
              children: [
                Icon(
                  Icons.lock,
                  size: 16,
                  color: Colors.grey.shade600,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'securePayment'.tr,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    // Manual completion - user confirms payment done
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        title: Text('confirmPayment'.tr),
                        content: Text('didYouCompletePayment'.tr),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('no'.tr),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              widget.onPaymentComplete(true);
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).primaryColor,
                            ),
                            child: Text(
                              'yes'.tr,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Text('paymentDone'.tr),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
