import 'dart:ui';
import 'package:cozy_stay/core/utils/constants/lottie.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../utils/constants/app_dimensions.dart';
import '../../utils/constants/colors.dart';
import '../../utils/extensions/color_theme_ext.dart';

class LoadingPage extends StatelessWidget {
  final Color color;
  LoadingPage({
    super.key,
    this.color = MyColor.primary,
    this.lottieAnimation = LottieAsset.loading,
  });
  String lottieAnimation;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        //Blur Background
        BackdropFilter(
          filter: ImageFilter.blur(),
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            color: MyColor.black.withValues(alpha: 0.3),
          ),
        ),
        // CircleProgress()
        Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            children: <Widget>[
              Expanded(
                child: Center(
                  child: SizedBox(
                    width: 130,
                    height: 130,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        color: context.adaptive(
                          light: MyColor.lynxWhite,
                          dark: MyColor.dark4,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: LottieBuilder.asset(lottieAnimation),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
