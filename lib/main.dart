import 'package:buildtrace/UI/login_screen/login_view.dart';
import 'package:buildtrace/UI/signup_screen/signup_screen_view.dart';
import 'package:buildtrace/UI/successfully_login/successfull_screen.dart';
import 'package:buildtrace/app/app.locator.dart';
import 'package:buildtrace/app/app.router.dart';
import 'package:flutter/material.dart';
import 'package:stacked_services/stacked_services.dart';

void main() async {
  await setupLocator();
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: StackedService.navigatorKey,
      onGenerateRoute: StackedRouter().onGenerateRoute,
      debugShowCheckedModeBanner: false,
    );
  }
}
