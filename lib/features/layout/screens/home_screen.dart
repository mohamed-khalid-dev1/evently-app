import 'package:evently_app/core/provider/app_provider.dart';
import 'package:evently_app/core/theme/app_colors.dart';
import 'package:evently_app/features/layout/manager/layout_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var appProvider = Provider.of<AppProvider>(context);
    return Consumer<LayoutProvider>(
      builder: (context, provider, child) => Column(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              color: AppColors.primaryColor,
            ),
            child: SafeArea(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Welcome Back ✨",
                              style: theme.textTheme.bodyMedium!.copyWith(
                                color: theme.scaffoldBackgroundColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              provider.user.displayName?.toUpperCase() ?? "",
                              style: theme.textTheme.titleLarge!.copyWith(
                                color: theme.scaffoldBackgroundColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Image.asset(
                        appProvider.themeMode == ThemeMode.light
                            ? "assets/icons/light.png"
                            : "assets/icons/dark.png",
                        width: 36,
                        height: 36,
                        color: AppColors.lightColor,
                      ),
                      Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: AppColors.lightColor,
                        ),
                        child: Text(
                          appProvider.local.toUpperCase(),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, color: Colors.white),
                      SizedBox(width: 4),
                      Text(
                        "Cairo ,Egypt",
                        style: theme.textTheme.bodyMedium!.copyWith(
                          color: theme.scaffoldBackgroundColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
