import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';

class ProvinceTitleTag extends StatelessWidget {
  const ProvinceTitleTag({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ClipPath(
          clipper: _ArrowLeftClipper(),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            decoration: BoxDecoration(
              color: MyColor.primary.withOpacity(0.6),
              borderRadius: BorderRadius.circular(3),
              border: BoxBorder.fromLTRB(
                right: BorderSide(color: MyColor.primary, width: 10),
              ),
            ),
            child: Text(
              name,
              style: context.txt.titleSmall!.apply(color: MyColor.lynxWhite),
            ),
          ),
        ),
      ],
    );
  }
}

class _ArrowLeftClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    // Arrow pointing LEFT
    path.moveTo(15, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(15, size.height);
    path.lineTo(0, size.height / 2);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(_) => false;
}
