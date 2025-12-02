import 'package:flutter/cupertino.dart';

import '../../utils/extensions/text_theme_ext.dart';

class HeadingTitle extends StatelessWidget {
  HeadingTitle({super.key, required this.title});
  String title;

  @override
  Widget build(BuildContext context) {
    return Text(title, style: context.txt.titleMedium);
  }
}
