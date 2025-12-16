import 'package:cozy_stay/features/bakong/domains/entities/bakong_data_entity.dart';

class BakongDataModel extends BakongDataEntity {
  BakongDataModel({
    required super.md5,
    required super.qr,
    required super.qrImage,
  });

  factory BakongDataModel.fromJson(Map<String, dynamic> json) {
    return BakongDataModel(
      md5: json['md5'] ?? "",
      qr: json['qr'] ?? "",
      qrImage: json['qr_image'] ?? "",
    );
  }
}
