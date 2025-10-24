import 'package:chatboxapp/core/constant/app_color.dart';
import 'package:chatboxapp/core/constant/app_image.dart';
import 'package:chatboxapp/core/extensions/theme_extension.dart';
import 'package:chatboxapp/screens/widget/appbutton.dart';
import 'package:chatboxapp/screens/widget/socialbutton.dart';
import 'package:chatboxapp/screens/widget/widget_image.dart';
import 'package:flutter/material.dart';
import 'package:chatboxapp/screens/signup.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      body: Stack(
        children: [
          Positioned(child: ImageWidget(imagePath: AppImages.background)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 60),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [
                    ImageWidget(imagePath: AppImages.logo, height: 30),
                    Text("Chatbox"),
                  ],
                ),

                SizedBox(height: 50),

                Text(
                  "Connect friends",
                  style: context.textTheme.titleLarge?.copyWith(
                    fontSize: 55,
                    letterSpacing: 2,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 10),

                Text(
                  "easily & quickly",
                  style: context.textTheme.titleLarge?.copyWith(
                    fontSize: 55,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 25),
                Text(
                  "Our chat app is the perfect way to stay \nconnected with friends and family.",
                  style: context.textTheme.bodySmall?.copyWith(
                    fontSize: 14,
                    wordSpacing: 2,
                    letterSpacing: 2,
                    color: Colors.white,
                  ),
                ),
                Spacer(),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 15,
                  children: [
                    SocialButton(
                      imagePath: AppImages.facebook,
                      onPressed: () {},
                    ),
                    SocialButton(imagePath: AppImages.google, onPressed: () {}),
                    SocialButton(imagePath: AppImages.apple, onPressed: () {}),
                  ],
                ),
                SizedBox(height: 50),
                AppButton(
                  onPressed: () {
                    Navigator.pushNamed(context, "signup");
                  },
                  text: 'Sign up with an email',
                ),
                SizedBox(height: 30),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Existing account? ",
                      style: context.textTheme.bodySmall?.copyWith(
                        color: AppColor.black,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, "login");
                      },
                      child: Text(
                        "Log in",
                        style: context.textTheme.bodySmall?.copyWith(
                          color: AppColor.white,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 60),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
