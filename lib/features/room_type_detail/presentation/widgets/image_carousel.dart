import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';

import '../../../../core/utils/entities/image_data_entity.dart';

class RoomTypeCarousel extends StatelessWidget {
  const RoomTypeCarousel({super.key, required this.images});

  final ImageDataEntity images;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: PageView.builder(
        itemCount: images.getGeneralLength,
        itemBuilder: (context, index) {
          return CachedNetworkImage(
            imageUrl: images.general[index].imageUrl,
            fit: BoxFit.cover,
          );
        },
      ),
    );
  }
}
