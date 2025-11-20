import 'package:cozy_stay/features/home/data/models/category_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class ListRoomTypeWidget extends StatelessWidget {
  ListRoomTypeWidget({super.key, required this.data});
  List<CategoryData> data;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12),
      height: 50,
      child: ListView.builder(
        itemCount: data.length,
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          return Row(
            children: [
              MyRoomTypeItem(
                title: data[index].name,
                icon: SvgPicture.network(data[index].icon.toString()),
              ),
              SpaceX(),
            ],
          );
        },
      ),
    );
  }
}

class MyRoomTypeItem extends StatelessWidget {
  MyRoomTypeItem({
    super.key,
    this.title,
    required this.icon,
    this.iconColor = MyColor.mazarineBlue,
    this.borderColor = MyColor.grey1,
  });
  Color borderColor;
  Color iconColor;
  String? title;
  Widget icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: MyColor.grey1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          icon,
          SizedBox(width: 12),
          Text(title ?? '', style: context.txt.bodyLarge),
        ],
      ),
    );
  }
}
