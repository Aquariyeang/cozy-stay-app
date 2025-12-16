import 'dart:typed_data';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../utils/constants/enum.dart';
import 'curve_edge.dart';

class MyCurveImage extends StatelessWidget {
  MyCurveImage({
    super.key,
    this.height,
    this.useCurve = true,
    this.width,
    this.padding = 0,
    required this.imageType,
    this.backgroundColor,
    this.margin,
    this.fit = BoxFit.cover,
    this.border,
    this.applyImageRadius = true,
    this.borderRadius = 0,
    this.image,
    this.bytes,
  });
  double? height, width;
  bool useCurve;
  final double padding;
  final ImageType imageType;
  final Color? backgroundColor;
  final EdgeInsets? margin;
  final BoxFit? fit;
  final BoxBorder? border;
  final bool applyImageRadius;
  final double borderRadius;
  final String? image;
  final Uint8List? bytes; // for memory
  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: useCurve ? MyCustomClipPath() : null,
      child: Container(
        margin: margin,
        width: width,
        height: height,
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          border: border,
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: _buildImageWidget(),
      ),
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
        throw UnimplementedError();
    }
    return ClipRRect(
      borderRadius: applyImageRadius
          ? BorderRadius.circular(borderRadius)
          : BorderRadius.zero,
      child: imageWidget,
    );
  }

  Widget _buildNetworkImage() {
    if (image != null) {
      return CachedNetworkImage(
        fit: fit,
        imageUrl: image!,
        errorWidget: (context, url, error) => const Icon(Icons.error),
        progressIndicatorBuilder: (context, url, downloadProgress) =>
            const SizedBox(),
      );
    } else {
      return Container();
    }
  }

  Widget _buildAssetImage() {
    if (image != null) {
      return Image.asset(image!, fit: fit);
    } else {
      return Container();
    }
  }

  Widget _buildMemoryImage() {
    if (bytes != null) {
      return Image.memory(bytes!, fit: fit);
    } else {
      return Container();
    }
  }
}
