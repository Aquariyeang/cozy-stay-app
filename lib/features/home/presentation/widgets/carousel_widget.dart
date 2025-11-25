import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cozy_stay/features/home/data/models/carousel_model.dart';
import 'package:cozy_stay/features/home/presentation/controllers/carousel_controller.dart';
import 'package:cozy_stay/features/home/presentation/widgets/shimmers.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../core/utils/extensions/size_ext.dart';

class CarouselWidget extends StatelessWidget {
  CarouselWidget({super.key, required this.controller});
  MCarouselController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final data = controller.carouselList;

      if (controller.isLoading.value) {
        return CarouselShimmer();
      }
      return CarouselSlider.builder(
        carouselController: CarouselSliderController(),
        itemCount: data.length,
        itemBuilder: (BuildContext context, int index, int realIndex) {
          return SizedBox(
            width: double.infinity,
            child: CachedNetworkImage(
              imageUrl: data[index].image.toString(),
              fit: BoxFit.cover,
            ),
          );
        },
        options: CarouselOptions(
          height: 200.scale(context),
          viewportFraction: 1,
          autoPlay: true,
        ),
      );
    });
  }
}
