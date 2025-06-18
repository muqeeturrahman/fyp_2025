import 'package:Fate/res/routes/routes_name.dart';
import 'package:Fate/view/splash_screen.dart';
import 'package:get/get.dart';

class AppRoutes {
  static appRoutes() => [
        GetPage(
          name: RoutesName.splashScreen,
          page: () => const SplashScreen(),
          transition: Transition.leftToRightWithFade,
          transitionDuration: const Duration(microseconds: 250),
        ),
      ];
}
