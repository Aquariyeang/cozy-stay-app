import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:flutter/cupertino.dart';

class StatusWidget extends StatelessWidget {
  StatusWidget({
    super.key,
    required this.status,
    this.color,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
  });
  final String status;
  Color? color;
  EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: padding,
      decoration: BoxDecoration(
        color: color?.withOpacity(0.1),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        status,
        style: context.txt.bodyMedium!.apply(color: color),
        maxLines: 1,
      ),
    );
  }
}
