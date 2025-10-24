import 'package:chatboxapp/core/constant/app_color.dart';
import 'package:chatboxapp/core/constant/app_image.dart';
import 'package:chatboxapp/core/extensions/theme_extension.dart';
import 'package:chatboxapp/provider.dart/auth_provider.dart';
import 'package:chatboxapp/screens/widget/appbutton.dart';
import 'package:chatboxapp/screens/widget/or_widget.dart';
import 'package:chatboxapp/screens/widget/socialbutton.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    var authProvider = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 10,
          children: [
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: context.textTheme.titleMedium?.copyWith(
                  color: AppColor.textColor(context),
                ),
                children: [
                  TextSpan(
                    text: "Log In ",
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      decorationColor: AppColor.primary,
                      decorationThickness: 6,
                    ),
                  ),
                  TextSpan(text: "To ChatBox"),
                ],
              ),
            ),
            Text(
              "Welcome back! Sign in using your social \naccount or email to continue us.",
              textAlign: TextAlign.center,
              style: context.textTheme.bodySmall?.copyWith(
                color: AppColor.grey,
                fontSize: 14,
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 15,
              children: [
                SocialButton(
                  imagePath: AppImages.facebook,
                  onPressed: () {},
                  boderColor: AppColor.black,
                ),
                SocialButton(
                  imagePath: AppImages.google,
                  onPressed: () {},
                  boderColor: AppColor.black,
                ),
                SocialButton(
                  imagePath: AppImages.apple,
                  onPressed: () {},
                  boderColor: AppColor.black,
                ),
              ],
            ),
            OrWidget(),

            Form(
              child: Column(
                spacing: 10,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Email",
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColor.primary,
                        ),
                      ),
                      TextFormField(controller: authProvider.emailController),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Password",
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColor.primary,
                        ),
                      ),
                      TextFormField(
                        controller: authProvider.passwordController,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: context.screenSize.height * 0.20),
            Consumer<AuthProvider>(
              builder: (context, authProvider, _) {
                return authProvider.isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                          color: AppColor.primary,
                        ),
                      )
                    : AppButton(
                        onPressed: () {
                          context.read<AuthProvider>().login();
                        },
                        text: "Login",
                      );
              },
            ),
            GestureDetector(
              onTap: () {
                Navigator.popAndPushNamed(context, "forget-password");
              },
              child: Text(
                "Forget Password?",
                style: context.textTheme.bodyMedium?.copyWith(
                  color: AppColor.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
