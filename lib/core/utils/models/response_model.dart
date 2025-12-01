import 'package:cozy_stay/core/utils/entities/response_entity.dart';

class ResponseModel extends ResponseEntity {
  ResponseModel({required super.message, required super.success});

  factory ResponseModel.fromJson(Map<String, dynamic> json) {
    return ResponseModel(message: json["message"], success: json["success"]);
  }
}
