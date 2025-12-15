import 'package:cozy_stay/core/bindings/auth_binding.dart';
import 'package:cozy_stay/core/bindings/language_binding.dart';
import 'package:cozy_stay/core/bindings/profile_binding.dart';
import 'package:cozy_stay/core/bindings/verify_code_binding.dart';
import 'package:cozy_stay/core/widgets/wrappers/main_page_wrapper.dart';
import 'package:cozy_stay/features/auth/presentation/page/verify_page/verify_page.dart';
import 'package:cozy_stay/features/profile/presentation/page/profile_page.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/default_route.dart';
import '../core/utils/constants/navigation_id.dart';
import '../features/auth/presentation/page/login/login_page.dart';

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
                bindings: [AuthBinding(), ProfileBinding(), LanguageBinding()],
                page: () => MainPageWrapper(
                  child: ProfilePage(),
                  isShowBottomNavBar: true,
                ),
              );
            }

          case MyRoute.login:
            {
              return GetPageRoute(
                settings: settings,
                binding: AuthBinding(),
                page: () => MainPageWrapper(
                  child: LoginPage(navId: MyNavIDs.profile),
                  isShowBottomNavBar: false,
                ),
              );
            }
          case MyRoute.verify:
            {
              return GetPageRoute(
                settings: settings,
                binding: VerifyCodeBinding(),
                page: () => MainPageWrapper(
                  child: VerifyPage(
                    email: settings.arguments is Map
                        ? (settings.arguments as Map)['email']
                        : '',
                    navId: MyNavIDs.profile,
                  ),
                  isShowBottomNavBar: false,
                ),
              );
            }
        }
        return null;
      },
    );
  }
}
