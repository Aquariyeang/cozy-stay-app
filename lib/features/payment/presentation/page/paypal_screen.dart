import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../booking_history/presentation/controllers/booking_history_controller.dart';
import '../controllers/payment_controller.dart';

class PaypalScreen extends StatefulWidget {
  PaypalScreen({super.key, required this.bookingId});
  int bookingId;

  @override
  State<PaypalScreen> createState() => _PaypalScreenState();
}

class _PaypalScreenState extends State<PaypalScreen> {
  final paymentController = Get.find<PaymentController>();
  InAppWebViewController? inAppWebViewController;
  @override
  void initState() {
    paymentController.createPayment(bookingId: widget.bookingId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Obx(() {
        final approveUrl = paymentController.approvalUrl.value;
        if (approveUrl.isEmpty) {
          return Center(
            child: Text(
              "Waiting for paypal",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          );
        }
        return paymentController.isLoading.value
            ? Center(child: CircularProgressIndicator())
            : InAppWebView(
                initialSettings: InAppWebViewSettings(javaScriptEnabled: true),
                initialUrlRequest: URLRequest(
                  url: WebUri(paymentController.approvalUrl.value),
                ),
                onWebViewCreated: (controller) {
                  inAppWebViewController = controller;
                  inAppWebViewController?.addJavaScriptHandler(
                    handlerName: 'closeWebView',
                    callback: (args) {
                      Get.back();
                    },
                  );
                },
                onLoadStart: (inAppWebViewController, url) {
                  if (url != null) {
                    print("onLoadStart : $url");
                  } else {
                    Get.snackbar("Error", "Something went wrong");
                  }
                },
                onLoadStop: (inAppWebViewController, url) {
                  if (url != null) {
                    print("onLoad Stop : $url");
                    if (url.toString().contains(
                      "http://192.168.23.73/payment-success",
                    )) {
                      paymentController.checkingPaymentStatus(
                        bookingId: widget.bookingId,
                      );
                      Get.back();
                      print("Call Checking");
                    }
                  }
                  paymentController.isLoading.value = false;
                },
              );
      }),
    );
  }
}
