import 'package:flutter/cupertino.dart' hide Text;
import 'package:flutter/material.dart' hide Text;
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../core/widgets/appbars/tool_bar_content_widget.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final outer = Get.put(ToolBarContentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Container());
  }
}
