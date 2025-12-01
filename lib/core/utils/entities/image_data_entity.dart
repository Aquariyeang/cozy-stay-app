import 'package:cozy_stay/core/utils/entities/image_entity.dart';

class ImageDataEntity {
  final List<ImageEntity> primary;
  final List<ImageEntity> secondary;
  final List<ImageEntity> general;

  ImageDataEntity({
    required this.primary,
    required this.secondary,
    required this.general,
  });

  int get getTotalLength => primary.length + secondary.length + general.length;
  int get getPrimaryLength => primary.length;
  int get getSecondaryLength => secondary.length;
  int get getGeneralLength => general.length;

  ImageDataEntity.empty() : primary = [], secondary = [], general = [];
}
