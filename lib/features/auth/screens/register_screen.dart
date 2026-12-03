import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently_app/core/provider/app_provider.dart';
import 'package:evently_app/core/routes/app_route_name.dart';
import 'package:evently_app/core/theme/app_colors.dart';
import 'package:evently_app/core/widgets/custom_btn.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:evently_app/features/auth/manager/auth_provider.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  bool isShowPassword = true;
  bool isViewPassword = true;

  @override
  Widget build(BuildContext context) {
    var appProvider = Provider.of<AppProvider>(context);
    var theme = Theme.of(context);
    var localization = AppLocalizations.of(context);
    return ChangeNotifierProvider(
      create: (context) => AuthProvider(),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Consumer<AuthProvider>(
                      builder: (context, provider, child) => Form(
                        key: provider.formKey,
                        child: Column(
                          children: [
                            Spacer(),
                            Center(
                              child: Hero(
                                tag: "logo",
                                child: Image.asset("assets/logo/app_logo.png"),
                              ),
                            ),

                            Hero(
                              tag: "appName",
                              child: Material(
                                elevation: 0,
                                color: Colors.transparent,
                                child: Text(
                                  localization!.title,
                                  style: GoogleFonts.jockeyOne(
                                    color: AppColors.primaryColor,
                                    fontSize: 36,
                                  ),
                                ),
                              ),
                            ),
                            Spacer(),
                            TextFormField(
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "please enter name";
                                } else {
                                  return null;
                                }
                              },
                              controller: provider.nameController,
                              onTapOutside: (event) {
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              decoration: InputDecoration(
                                prefixIcon: Icon(Icons.person),
                                hintText: localization.name,
                              ),
                            ),
                            SizedBox(height: 12),
                            TextFormField(
                              validator: (value) {
                                final bool emailValid = RegExp(
                                  r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                                ).hasMatch(value!);
                                if (value == null || value.isEmpty) {
                                  return "please enter Email";
                                } else if (!emailValid) {
                                  return "please enter valid Email";
                                } else {
                                  return null;
                                }
                              },
                              controller: provider.emailController,
                              onTapOutside: (event) {
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              decoration: InputDecoration(
                                prefixIcon: Icon(Icons.mail),
                                hintText: localization.email,
                              ),
                            ),
                            SizedBox(height: 12),
                            StatefulBuilder(
                              builder: (context, setState) => TextFormField(
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "please enter password";
                                  } else if (value.length < 6) {
                                    return "must be length more 6 number";
                                  } else {
                                    return null;
                                  }
                                },
                                controller: provider.passwordController,
                                onTapOutside: (event) {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                },
                                obscureText: isShowPassword,
                                decoration: InputDecoration(
                                  prefixIcon: Icon(Icons.lock),
                                  hintText: localization.password,
                                  suffixIcon: InkWell(
                                    onTap: () {
                                      isShowPassword = !isShowPassword;
                                      setState(() {});
                                    },
                                    child: Icon(
                                      isShowPassword
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 12),
                            StatefulBuilder(
                              builder: (context, setState) => TextFormField(
                                validator: (value) {
                                  if (value !=
                                      provider.passwordController.text) {
                                    return "password not matched";
                                  } else {
                                    return null;
                                  }
                                },
                                controller: provider.rePasswordController,
                                onTapOutside: (event) {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                },
                                obscureText: isViewPassword,
                                decoration: InputDecoration(
                                  prefixIcon: Icon(Icons.lock),
                                  hintText: localization.rePassword,
                                  suffixIcon: InkWell(
                                    onTap: () {
                                      isViewPassword = !isViewPassword;
                                      setState(() {});
                                    },
                                    child: Icon(
                                      isViewPassword
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Spacer(),
                            Row(
                              children: [
                                Expanded(
                                  child: CustomBtn(
                                    isLoading: provider.isLoading,
                                    text: localization.createAccount,
                                    onTap: () {
                                      provider.createAccount(context);
                                    },
                                  ),
                                ),
                              ],
                            ),
                            Spacer(),
                            Text.rich(
                              TextSpan(
                                text: localization.haveAccount,
                                style: TextStyle(fontWeight: FontWeight.bold),
                                children: [
                                  TextSpan(
                                    text: localization.login,
                                    style: theme.textTheme.bodyLarge!.copyWith(
                                      color: AppColors.primaryColor,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.italic,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColors.primaryColor,
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Navigator.pushReplacementNamed(
                                          context,
                                          RouteName.login,
                                        );
                                      },
                                  ),
                                ],
                              ),
                            ),
                            Spacer(),
                            AnimatedToggleSwitch<String>.rolling(
                              textDirection: TextDirection.ltr,
                              height: 40,
                              current: appProvider.local,
                              values: ["en", "ar"],
                              onChanged: (value) {
                                appProvider.changeLanguage(value);
                              },
                              iconList: [
                                Image.asset("assets/icons/en.png"),
                                Image.asset("assets/icons/ar.png"),
                              ],
                              indicatorIconScale: 1.2,
                              style: ToggleStyle(
                                backgroundColor: Colors.transparent,
                                borderColor: AppColors.primaryColor,
                                indicatorColor: AppColors.primaryColor,
                              ),
                            ),
                            Spacer(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
