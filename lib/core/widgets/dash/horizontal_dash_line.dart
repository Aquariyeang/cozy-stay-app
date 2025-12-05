import 'package:flutter/material.dart';

class HorizontalDash extends StatelessWidget {
  final double width; // total width of the line
  final double height; // line thickness
  final Color color;
  final double dashWidth; // length of each dash
  final double dashGap; // space between dashes

  const HorizontalDash({
    Key? key,
    this.width = double.infinity,
    this.height = 2.0,
    this.color = Colors.black,
    this.dashWidth = 10.0,
    this.dashGap = 5.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final boxWidth = constraints.constrainWidth();
          final dashCount = (boxWidth / (dashWidth + dashGap)).floor();

          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(dashCount, (_) {
              return Container(width: dashWidth, height: height, color: color);
            }),
          );
        },
      ),
    );
  }
}
