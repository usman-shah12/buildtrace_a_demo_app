import 'package:buildtrace/UI/login_screen/login_view.dart';
import 'package:buildtrace/UI/onboarding_screen/onboard_view.dart';
import 'package:buildtrace/UI/signup_screen/signup_screen_view.dart';
import 'package:buildtrace/UI/successfully_login/successfull_screen.dart';
import 'package:stacked/stacked_annotations.dart';

@StackedApp(
  routes: [
    MaterialRoute(page: Onboardscreen, initial: true),
    MaterialRoute(page: Loginscreen, path: '/login'),
    MaterialRoute(page: SignupScreenView, path: "/signup"),
    MaterialRoute(page: SuccessfullScreen, path: '/success'),
  ],
  dependencies: [],
)
class App {}
