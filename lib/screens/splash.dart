import 'package:chatboxapp/core/constant/app_color.dart';
import 'package:chatboxapp/core/constant/app_image.dart';
import 'package:chatboxapp/core/extensions/theme_extension.dart';
import 'package:chatboxapp/provider.dart/splash_provider.dart';
import 'package:chatboxapp/screens/widget/widget_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<SplashProvider>().init(context);
    return Scaffold(
      body: Container(
        color: AppColor.getSplashColor(context),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ImageWidget(
                imagePath: AppImages.logo,
                color: AppColor.logoColor(context),
              ),
              Text(
                "Chatbox",
                style: context.textTheme.bodyLarge?.copyWith(
                  color: AppColor.textColor(context),
                  fontSize: 40,
                  fontStyle: FontStyle.italic,
                ),
              ),
              // ThemeModeSwicth(),
            ],
          ),
        ),
      ),
    );
  }
}
