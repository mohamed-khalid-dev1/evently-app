import 'package:evently_app/core/provider/app_provider.dart';
import 'package:evently_app/core/routes/app_route_name.dart';
import 'package:evently_app/core/theme/app_colors.dart';
import 'package:evently_app/features/layout/manager/layout_provider.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var locale = AppLocalizations.of(context);
    var appProvider = Provider.of<AppProvider>(context);
    return Consumer<LayoutProvider>(
      builder: (context, provider, child) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadiusDirectional.only(
                bottomStart: Radius.circular(64),
              ),
              color: AppColors.primaryColor,
            ),
            child: SafeArea(
              child: Column(
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadiusDirectional.only(
                          topStart: Radius.circular(24),
                          bottomEnd: Radius.circular(360),
                          topEnd: Radius.circular(360),
                          bottomStart: Radius.circular(360),
                        ),
                        child: Image.asset(
                          "assets/images/route.jpg",
                          width: 124,
                          height: 124,
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              provider.user.displayName?.toUpperCase() ?? "",
                              style: theme.textTheme.titleLarge!.copyWith(
                                color: AppColors.lightColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              provider.user.email ?? "",
                              style: theme.textTheme.bodyMedium!.copyWith(
                                color: AppColors.lightColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    locale!.language,
                    style: theme.textTheme.titleMedium!.copyWith(fontSize: 20),
                  ),
                  SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.primaryColor),
                    ),
                    child: DropdownButton(
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                      underline: SizedBox(),
                      padding: EdgeInsets.all(5),
                      isExpanded: true,
                      value: appProvider.local,
                      items: [
                        DropdownMenuItem(
                          child: Text(locale.arabic),
                          value: "ar",
                        ),
                        DropdownMenuItem(
                          child: Text(locale.english),
                          value: "en",
                        ),
                      ],
                      onChanged: (value) {
                        appProvider.changeLanguage(value!);
                      },
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    locale.theme,
                    style: theme.textTheme.titleMedium!.copyWith(fontSize: 20),
                  ),
                  SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.primaryColor),
                    ),
                    child: DropdownButton(
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                      underline: SizedBox(),
                      padding: EdgeInsets.all(5),
                      isExpanded: true,
                      value: appProvider.themeMode,
                      items: [
                        DropdownMenuItem(
                          value: ThemeMode.light,
                          child: Text(locale.light),
                        ),
                        DropdownMenuItem(
                          value: ThemeMode.dark,
                          child: Text(locale.dark),
                        ),
                      ],
                      onChanged: (value) {
                        appProvider.changeThemeMode(value!);
                      },
                    ),
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () async {
                      await FirebaseAuth.instance.signOut();
                      Navigator.pushReplacementNamed(context, RouteName.login);
                    },
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.logout_outlined, color: Colors.white),
                          SizedBox(width: 8),
                          Text(
                            locale.logout,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
