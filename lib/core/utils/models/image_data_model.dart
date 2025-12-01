import 'package:cozy_stay/core/utils/entities/image_data_entity.dart';

import '../entities/image_entity.dart';
import 'image_model.dart';

class ImageDataModel extends ImageDataEntity {
  ImageDataModel({
    required super.primary,
    required super.secondary,
    required super.general,
  });
  factory ImageDataModel.fromJson(Map<String, dynamic> json) {
    return ImageDataModel(
      primary: List<ImageEntity>.from(
        json['primary'].map((x) => ImageModel.fromJson(x)),
      ),
      secondary: List<ImageEntity>.from(
        json['secondary'].map((x) => ImageModel.fromJson(x)),
      ),
      general: List<ImageEntity>.from(
        json['general'].map((x) => ImageModel.fromJson(x)),
      ),
    );
  }
}
