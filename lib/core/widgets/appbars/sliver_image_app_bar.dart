import 'package:cached_network_image/cached_network_image.dart';
import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../utils/constants/colors.dart';
import '../../utils/constants/enum.dart';
import '../../utils/constants/images.dart';
import '../../utils/constants/sizes.dart';
import '../../utils/extensions/text_theme_ext.dart';
import '../../utils/helpers/size_calculator.dart';
import '../containers/rounded_container.dart';

class SliverImageAppBar extends StatelessWidget implements PreferredSizeWidget {
  SliverImageAppBar({
    super.key,
    this.applyEdge = true,
    this.image,
    this.fit = BoxFit.cover,
    this.title,
    required this.imageAsset,
    required this.imageType,
    required this.navID,
  });
  bool applyEdge;
  String imageAsset;
  ImageType imageType;
  final BoxFit? fit;
  final String? image;
  String? title;
  int navID;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      leading: IconButton(
        onPressed: () {
          Get.back(id: navID);
        },
        icon: SvgPicture.asset(
          MyImageAsset.backIcon,
          width: IconSize.normal,
          height: IconSize.normal,
        ),
      ),
      pinned: true,
      backgroundColor: MyColor.white,
      surfaceTintColor: MyColor.white,
      expandedHeight: MyCalculator.getScreenHeight(15),
      //--------------CurveAngkorImage-------------//
      flexibleSpace: _buildImageWidget(),
    );
  }

  Widget _buildImageWidget() {
    Widget imageWidget;
    switch (imageType) {
      case ImageType.network:
        imageWidget = _buildNetworkImage();
        break;
      case ImageType.asset:
        imageWidget = _buildAssetImage();
        break;
      case ImageType.memory:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
    return imageWidget;
  }

  Widget _buildNetworkImage() {
    if (image != null) {
      return Stack(
        children: [
          Positioned.fill(
            child: CachedNetworkImage(
              fit: fit,
              imageUrl: image!,
              errorWidget: (context, url, error) => const Icon(Icons.error),
              progressIndicatorBuilder: (context, url, downloadProgress) =>
                  const SizedBox(),
            ),
          ),
          Positioned(
            bottom: 7,
            right: 7,
            child: MyRoundedContainer(
              padding: EdgeInsets.all(8),
              radius: MySize.smRadius,
              color: title.isNull ? Colors.transparent : CupertinoColors.white,
              child: Text(title ?? '', style: Get.context?.txt.titleSmall),
            ),
          ),
        ],
      );
    } else {
      return Container();
    }
  }

  Widget _buildAssetImage() {
    if (image != null) {
      return Stack(
        children: [
          Positioned.fill(child: Image.asset(image!, fit: fit)),
          Positioned(
            bottom: 7,
            right: 7,
            child: MyRoundedContainer(
              padding: EdgeInsets.all(8),
              radius: MySize.smRadius,
              color: title.isNull ? Colors.transparent : CupertinoColors.white,
              child: Text(title ?? '', style: Get.context?.txt.titleSmall),
            ),
          ),
        ],
      );
    } else {
      return Container();
    }
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(MyCalculator.getScreenHeight(15));
}
