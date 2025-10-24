import 'package:chatboxapp/core/constant/flint_client.dart';
import 'package:flint_client/flint_client.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  TextEditingController editingController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  bool isLoading = false;

  void register() async {
    try {
      isLoading = true;
      FlintResponse response = await AppClient.client.post(
        "/auth/register",

        body: {
          "email": emailController.text,
          "name": nameController.text,
          "password": passwordController.text,
          "confirm_password": confirmPasswordController,
        },
        onDone: (res, Error) {
          isLoading = false;
          notifyListeners();
          if (res.isSuccess) {
            print(res.data);
          }
        },
      );
    } on FlintError catch (e) {
      print(e.message);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void login() async {
    await AppClient.client.post(
      "/auth/login",
      body: {
        "email": emailController.text,
        "password": passwordController.text,
      },
      onDone: (res, error) {
        if (res.isSuccess) {
          print(res.data);
        }
      },
    );
  }
}
