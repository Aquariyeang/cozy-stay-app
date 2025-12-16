import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/constants/enum.dart';
import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:cozy_stay/core/utils/constants/shadow.dart';
import 'package:cozy_stay/core/utils/extensions/color_theme_ext.dart';
import 'package:cozy_stay/core/widgets/button/primary_button.dart';
import 'package:cozy_stay/core/widgets/containers/rounded_container.dart';
import 'package:cozy_stay/core/widgets/images/rounded_image.dart';
import 'package:cozy_stay/core/widgets/spacing/spacing.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../../core/utils/helpers/size_calculator.dart';
import '../../../../core/widgets/appbars/tool_bar_content_widget.dart';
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
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: ToolBarContentWidget(
        controller: bookingDetailController.toolBarContentController,
        title: 'Booking Detail',
        navId: MyNavIDs.booking,
      ),
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          AspectRatio(
            aspectRatio: 16 / 7,
            child: Image.asset(MyImageAsset.angkor, fit: BoxFit.cover),
          ),
          SingleChildScrollView(
            controller: bookingDetailController.scrollController,
            child: Padding(
              padding: EdgeInsets.only(top: 100, bottom: 20),
              child: Obx(() {
                final isLoading = bookingDetailController.isLoading.value;
                if (isLoading)
                  return Center(child: CircularProgressIndicator());

                final bookingDetail = bookingDetailController.bookingDetail;

                return MyRoundedContainer(
                  margin: EdgeInsets.symmetric(horizontal: 10),
                  color: context.card,
                  boxShadow: context.isDarkMode ? null : MyShadow.cardShadow,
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

                        if (stringToBookingStatus(bookingDetail.status) ==
                            BookingStatus.PENDING)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              PrimaryButton(
                                onPressed: () {
                                  Get.toNamed(
                                    MyRoute.payment,
                                    id: MyNavIDs.booking,
                                    arguments: {'bookingId': bookingId},
                                  );
                                },
                                buttonTitle: "Pay Now",
                              ),
                            ],
                          ),

                        if (!bookingDetail.qrCode.isNull)
                          RoundedImage(
                            width: 100,
                            height: 100,
                            padding: 0,
                            borderRadius: 0,
                            fit: BoxFit.cover,
                            imageType: ImageType.network,
                            image: bookingDetail.qrCode,
                          ),

                        HorizontalDash(
                          color: MyColor.primary,
                          height: 1,
                          dashWidth: 10,
                          dashGap: 4,
                        ),
                        SpaceY(),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
