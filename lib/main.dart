import 'package:cozy_stay/app.dart';
import 'package:cozy_stay/core/utils/controllers/bottom_nav_bar_controller.dart';
import 'package:cozy_stay/core/utils/controllers/loading_controller.dart';
import 'package:cozy_stay/core/utils/helpers/helper_functions.dart';
import 'package:cozy_stay/core/utils/local_storage/local_storage.dart';
import 'package:cozy_stay/core/utils/network/dio.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_utils/src/extensions/dynamic_extensions.dart';
import 'package:get_storage/get_storage.dart';

import 'core/utils/localize/app_translation.dart';
import 'core/utils/network/auth_service.dart';
import 'core/utils/theme/theme_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppTranslation.load();
  await dotenv.load(fileName: ".env");
  await GetStorage.init();
  Get.put(AuthService());
  Get.put(DioClientService());
  Get.put(ThemeController());
  Get.put(LoadingController());
  Get.put(BottomNavBarController());
  runApp(MyApp());
}
