import 'package:cozy_stay/core/utils/constants/api_routes.dart';
import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/core/widgets/dialogs/error_dialog.dart';
import 'package:cozy_stay/features/booking_detail/data/models/booking_detail_model.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class BookingDetailDataSource {
  final DioClientService _clientService;
  BookingDetailDataSource(this._clientService);

  Future<BookingDetailModel> getBookingDetail({required int bookingId}) async {
    try {
      final response = await _clientService.dio.get(
        ApiRoute.getBookingDetail(bookingId),
      );
      print(response.data);
      return BookingDetailModel.fromJson(response.data['data']);
    } catch (e) {
      showErrorDialog(Get.context!, e.toString());
      throw Exception(e);
    }
  }
}
