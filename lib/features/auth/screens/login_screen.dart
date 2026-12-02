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

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  bool isShowPassword = true;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppProvider>(context);
    var theme = Theme.of(context);
    var localization = AppLocalizations.of(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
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
                      SizedBox(height: 16),
                      Align(
                        alignment: AlignmentGeometry.centerRight,
                        child: InkWell(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              RouteName.forgetPassword,
                            );
                          },
                          child: Text(
                            localization.forgetPassword,
                            style: theme.textTheme.bodyLarge!.copyWith(
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.primaryColor,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ),
                      Spacer(),
                      Row(
                        children: [
                          Expanded(
                            child: CustomBtn(
                              text: localization.login,
                              onTap: () {},
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Text.rich(
                        TextSpan(
                          text: localization.notHaveAccount,
                          style: TextStyle(fontWeight: FontWeight.bold),
                          children: [
                            TextSpan(
                              text: localization.createAccount,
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
                                    RouteName.register,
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
                        current: provider.local,
                        values: ["en", "ar"],
                        onChanged: (value) {
                          provider.changeLanguage(value);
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
            );
          },
        ),
      ),
    );
  }
}
