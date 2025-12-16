import 'package:cozy_stay/core/utils/localize/app_translation.dart';
import 'package:cozy_stay/core/utils/localize/language.dart';
import 'package:cozy_stay/features/main/main_binding.dart';
import 'package:cozy_stay/routes/app_page.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/utils/theme/theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(411, 914),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        print("Width: ${ScreenUtil().screenWidth}");
        print("Height: ${ScreenUtil().screenHeight}");
        return GetMaterialApp(
          defaultTransition: Transition.cupertino,
          transitionDuration: Duration(milliseconds: 300),
          translations: AppTranslation(),
          locale: Language.getLocale(),
          fallbackLocale: const Locale('en', 'US'),
          getPages: AppPage.pages,
          initialBinding: MainBinding(),
          initialRoute: MyRoute.main,
          debugShowCheckedModeBanner: false,
          theme: MyTheme.lightTheme(context),
          darkTheme: MyTheme.darkTheme(context),
        );
      },
    );
  }
}
