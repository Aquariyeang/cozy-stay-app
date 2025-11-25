import '../../../features/home/data/models/province_model.dart';

class ResponseModel {
  String? success;
  String? message;
  ProvinceDataModel? data;
  ResponseModel({this.success, this.message, this.data});
  ResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null
        ? ProvinceDataModel.fromJson(json['data'])
        : null;
  }
}
