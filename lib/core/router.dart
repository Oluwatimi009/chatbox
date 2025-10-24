import 'package:chatboxapp/screens/login.dart';
import 'package:chatboxapp/screens/onboarding.dart';
import 'package:chatboxapp/screens/signup.dart';
import 'package:chatboxapp/screens/splash.dart';
import 'package:flutter/material.dart';

class AppRouter {
  Map<String, WidgetBuilder> route = {
    "splash": (BuildContext context) => Splash(),
    "onboarding": (BuildContext context) => Onboarding(),
    "login": (BuildContext context) => Login(),
    "signup": (BuildContext context) => SignUp(),
  };
}
