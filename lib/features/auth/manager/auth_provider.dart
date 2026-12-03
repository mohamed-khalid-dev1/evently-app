import 'package:evently_app/core/dialogs/app_dialogs.dart';
import 'package:evently_app/core/routes/app_route_name.dart';
import 'package:evently_app/features/auth/services/auth_services.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController rePasswordController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  bool isLoading = false;

  Future<void> createAccount(BuildContext context) async {
    isLoading = true;
    notifyListeners();
    if (formKey.currentState!.validate()) {
      try {
        var data = await AuthServices.createAccount(
          email: emailController.text,
          password: passwordController.text,
          name: nameController.text,
        );
        if (data != null) {
          AppDialogs.showMessage(
            "check your email",
            context,
            type: DialogType.success,
          );
        }
      } catch (e) {
        AppDialogs.showMessage(e.toString(), context, type: DialogType.error);
      }
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> login(BuildContext context) async {
    isLoading = true;
    notifyListeners();
    if (formKey.currentState!.validate()) {
      try {
        var user = await AuthServices.login(
          email: emailController.text,
          password: passwordController.text,
        );
        if (user!.user!.emailVerified) {
          AppDialogs.showMessage(
            "Welcome ${user.user!.displayName}",
            context,
            type: DialogType.success,
          );
          Navigator.pushReplacementNamed(context, RouteName.layout);
        } else {
          AppDialogs.showMessage(
            "Email Not Verified , check your email",
            context,
            type: DialogType.error,
          );
        }
      } catch (e) {
        AppDialogs.showMessage(
          "Invalid Email Or Password",
          context,
          type: DialogType.error,
        );
      }
    }
    isLoading = false;
    notifyListeners();
  }
}
