import 'dart:convert';

import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/constants/enum.dart';
import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:cozy_stay/core/utils/helpers/formatter.dart';
import 'package:cozy_stay/core/utils/helpers/helper_functions.dart';
import 'package:cozy_stay/core/utils/helpers/text_formatter.dart';
import 'package:cozy_stay/core/widgets/appbars/background_image_appbar.dart';
import 'package:cozy_stay/core/widgets/button/primary_button.dart';
import 'package:cozy_stay/core/widgets/containers/rounded_container.dart';
import 'package:cozy_stay/core/widgets/curve_edge/curve_image.dart';
import 'package:cozy_stay/core/widgets/icons/icon_tile.dart';
import 'package:cozy_stay/core/widgets/icons/svg_icon.dart';
import 'package:cozy_stay/core/widgets/images/rounded_image.dart';
import 'package:cozy_stay/core/widgets/status/status.dart';
import 'package:cozy_stay/core/widgets/templates/primary_layout.dart';
import 'package:cozy_stay/features/booking_detail/domain/entities/booking_detail_entity.dart';
import 'package:cozy_stay/features/booking_detail/presentation/widgets/info_tile.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../core/utils/helpers/size_calculator.dart';
import '../../../../core/widgets/dash/horizontal_dash_line.dart';
import '../../../../core/widgets/text/text_tile.dart';
import '../controllers/booking_detail_controller.dart';
import '../widgets/header_section.dart';
import '../widgets/price_section.dart';
import '../widgets/room_type_info.dart';
import '../widgets/user_booking_detail_info.dart';

class BookingDetailPage extends StatefulWidget {
  BookingDetailPage({super.key, required this.arguments});
  Map<String, dynamic> arguments;

  @override
  State<BookingDetailPage> createState() => _BookingDetailPageState();
}

class _BookingDetailPageState extends State<BookingDetailPage> {
  final bookingDetailController = Get.find<BookingDetailController>();
  late final bookingId = widget.arguments['bookingId'];
  late final primaryImage = widget.arguments['primaryImage'];
  @override
  void initState() {
    super.initState();
    bookingDetailController.getBookingDetail(bookingId: bookingId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                BackgroundImageAppbar(navId: MyNavIDs.booking),
                Obx(() {
                  final isLoading = bookingDetailController.isLoading.value;
                  if (isLoading) return CircularProgressIndicator();
                  final bookingDetail = bookingDetailController.bookingDetail;
                  return Transform.translate(
                    offset: const Offset(0, 100),
                    child: MyRoundedContainer(
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      color: MyColor.white,
                      child: Padding(
                        padding: PaddingCustom.xsPadding,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: CustomSpacing.defaultSpacing,
                          children: [
                            HeaderSection(),
                            HorizontalDash(
                              color: MyColor.primary,
                              height: 1,
                              dashWidth: 10,
                              dashGap: 4,
                            ),

                            RoomTypeInfo(
                              primaryImage: primaryImage,
                              bookingDetail: bookingDetail,
                            ),

                            UserBookingDetailInfo(bookingDetail: bookingDetail),
                            PriceSection(bookingDetail: bookingDetail),
                            stringToBookingStatus(bookingDetail.status) ==
                                    BookingStatus.PENDING
                                ? SizedBox(
                                    width: double.infinity,
                                    child: PrimaryButton(
                                      onPressed: () {
                                        print("On ress");
                                        Get.toNamed(
                                          MyRoute.payment,
                                          arguments: {'bookingId': bookingId},
                                        );
                                      },
                                      buttonTitle: "Pay Now",
                                    ),
                                  )
                                : SizedBox.shrink(),

                            !bookingDetail.qrCode.isNull
                                ? RoundedImage(
                                    width: 100,
                                    height: 100,
                                    padding: 0,
                                    borderRadius: 0,
                                    fit: BoxFit.cover,
                                    imageType: ImageType.network,
                                    image: bookingDetail.qrCode,
                                  )
                                : SizedBox.shrink(),
                            SizedBox(height: 10),
                            HorizontalDash(
                              color: MyColor.primary,
                              height: 1,
                              dashWidth: 10,
                              dashGap: 4,
                            ),
                            SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
