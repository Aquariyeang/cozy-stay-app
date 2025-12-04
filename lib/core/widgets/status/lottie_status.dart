import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/lottie.dart';
import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:cozy_stay/core/widgets/spacing/spacing.dart';
import 'package:flutter/cupertino.dart';
import 'package:lottie/lottie.dart';

class LottieStatus extends StatelessWidget {
  LottieStatus({
    super.key,
    required this.status,
    this.color,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
    required this.lottieAsset,
    this.width,
    this.height,
  });
  final String status;
  Color? color;
  EdgeInsets padding;
  String lottieAsset;
  double? width, height;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color?.withOpacity(0.1),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Lottie.asset(
            lottieAsset,
            width: width ?? IconSize.semiNormal,
            height: height ?? IconSize.semiNormal,
          ),
          SpaceX(),
          Text(status, style: context.txt.bodyMedium!.apply(color: color)),
        ],
      ),
    );
  }
}
