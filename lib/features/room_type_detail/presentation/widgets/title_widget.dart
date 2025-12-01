import 'package:flutter/cupertino.dart';

import '../../../../core/utils/extensions/text_theme_ext.dart';

class RoomTypeTitle extends StatelessWidget {
  const RoomTypeTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Text(
        title,
        style: context.txt.titleLarge,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
