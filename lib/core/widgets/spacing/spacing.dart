import 'package:flutter/cupertino.dart';

class SpaceX extends StatelessWidget {
  SpaceX({super.key, this.width = 10});
  double width;
  @override
  Widget build(BuildContext context) {
    return SizedBox(width: width, height: 0);
  }
}

class SpaceY extends StatelessWidget {
  SpaceY({super.key, this.height = 10});
  double height;
  @override
  Widget build(BuildContext context) {
    return SizedBox(width: 0, height: height);
  }
}
