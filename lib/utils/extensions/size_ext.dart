import 'package:flutter/material.dart';

extension ScaleExtension on num {
  double scaleFont(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    double scaleFactor;
    if (width < 360) {
      scaleFactor = 1.0;
    } else if (width < 480) {
      scaleFactor = 1.05;
    } else if (width < 720) {
      scaleFactor = 1.1;
    } else {
      scaleFactor = 1.15;
    }

    return this * scaleFactor;
  }

  double scale(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    double scale = (width / 400).clamp(1.0, 1.2);
    return this * scale;
  }
}
