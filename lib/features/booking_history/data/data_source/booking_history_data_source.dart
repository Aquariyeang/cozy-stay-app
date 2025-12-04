import 'package:cozy_stay/core/utils/constants/api_routes.dart';
import 'package:cozy_stay/core/utils/models/booking_model.dart';
import 'package:cozy_stay/core/utils/network/dio.dart';
import 'package:cozy_stay/features/booking_history/data/models/booking_history_model.dart';

class BookingHistoryDataSource {
  final DioClientService _dioClientService;
  BookingHistoryDataSource(this._dioClientService);

  Future<BookingHistoryModel> getBookingHistory() async {
    final response = await _dioClientService.dio.get(
      ApiRoute.getBookingHistory,
    );
    return BookingHistoryModel.fromJson(response.data['data']);
  }
}
