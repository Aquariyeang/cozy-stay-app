import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/enum.dart';
import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/widgets/button/primary_button.dart';
import 'package:cozy_stay/core/widgets/curve_edge/curve_image.dart';
import 'package:cozy_stay/core/widgets/dialogs/success_dialog.dart';
import 'package:cozy_stay/core/widgets/spacing/spacing.dart';
import 'package:cozy_stay/core/widgets/templates/primary_layout.dart';
import 'package:cozy_stay/core/widgets/text/heading_title.dart';
import 'package:cozy_stay/features/payment/presentation/page/paypal_screen.dart';
import 'package:cozy_stay/features/payment/presentation/widgets/payment_method_tile.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/payment_controller.dart';

class PaymentPage extends StatefulWidget {
  PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final args = Get.arguments;
  late int bookingId;

  final int abaIndex = 0;

  final int acledaIndex = 1;

  final int paypalIndex = 2;

  final paymentController = Get.find<PaymentController>();

  void initState() {
    bookingId = args['bookingId'];
    super.initState();
  }

  PaymentMethod selectedBank(int index) {
    switch (index) {
      case 0:
        {
          return PaymentMethod.ABA;
        }
      case 1:
        {
          return PaymentMethod.ACLEDA;
        }
      case 2:
        {
          return PaymentMethod.PAYPAL;
        }
      default:
        {
          return PaymentMethod.ABA;
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MyPrimaryLayout(
      showBackIcon: true,
      curveImage: MyCurveImage(
        imageType: ImageType.asset,
        image: MyImageAsset.angkor,
        fit: BoxFit.cover,
      ),
      child: Obx(() {
        if (paymentController.checkingLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        if (paymentController.paymentStatus.value.success) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            showPaymentSuccessDialog(context, "Payment Successful!");
          });
        }
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeadingTitle(title: "Payment Method"),
              SpaceY(height: CustomSpacing.defaultSpacing),
              Obx(() {
                final selectedIndex = paymentController.selectedIndex.value;
                return Column(
                  children: [
                    PaymentMethodTile(
                      index: abaIndex,
                      assetLogo: LogoAsset.abaLogo,
                      bankName: "ABA Bank",
                      onTap: () {
                        paymentController.onSelectedIndex(abaIndex);
                      },
                    ),
                    SpaceY(height: CustomSpacing.defaultSpacing),
                    PaymentMethodTile(
                      index: acledaIndex,
                      assetLogo: LogoAsset.acledaLogo,
                      bankName: "ACLEDA",
                      onTap: () {
                        paymentController.onSelectedIndex(acledaIndex);
                      },
                    ),
                    SpaceY(height: CustomSpacing.defaultSpacing),
                    PaymentMethodTile(
                      index: paypalIndex,
                      assetLogo: LogoAsset.paypalLogo,
                      bankName: "Pay Pal",
                      onTap: () {
                        paymentController.onSelectedIndex(paypalIndex);
                      },
                    ),
                  ],
                );
              }),
              SpaceY(height: 70),
              SizedBox(
                width: double.infinity,
                child: PrimaryButton(
                  buttonTitle: "Pay Now",
                  padding: PaddingCustom.lgButtonPadding,
                  onPressed: () {
                    final paymentMethod = selectedBank(
                      paymentController.selectedIndex.value,
                    );
                    if (paymentMethod == PaymentMethod.PAYPAL) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              PaypalScreen(bookingId: bookingId),
                        ),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
