import 'package:cozy_stay/features/profile/presentation/page/profile_page.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/default_route.dart';

import '../core/bindings/register_binding.dart';
import '../core/utils/constants/navigation_id.dart';
import '../features/auth/presentation/page/register/register_page.dart';

class ProfileRoute extends StatelessWidget {
  const ProfileRoute({super.key});
  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: Get.nestedKey(MyNavIDs.profile),
      initialRoute: MyRoute.profile,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case MyRoute.profile:
            {
              return GetPageRoute(
                settings: settings,
                page: () => ProfilePage(),
              );
            }
        }
        return null;
      },
    );
  }
}
