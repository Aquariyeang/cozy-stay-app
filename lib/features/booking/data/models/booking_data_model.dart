import 'package:cozy_stay/features/booking/domain/entities/booking_data_entity.dart';

import '../../../../core/utils/models/booking_model.dart';

class BookingDataModel extends BookingDataEntity {
  BookingDataModel({required super.booking, required super.success});
  factory BookingDataModel.fromJson(Map<String, dynamic> json) {
    return BookingDataModel(
      booking: BookingModel.fromJson(json['booking']),
      success: json['success'],
    );
  }
}
