import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';

import '../../../../core/utils/entities/image_data_entity.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class RoomTypeExtraImage extends StatelessWidget {
  const RoomTypeExtraImage({super.key, required this.images});

  final ImageDataEntity images;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: images.general
          .map(
            (e) => Column(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: CachedNetworkImage(
                    imageUrl: e.imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
                SpaceY(),
              ],
            ),
          )
          .toList(),
    );
  }
}
