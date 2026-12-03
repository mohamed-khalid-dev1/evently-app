import 'package:evently_app/features/layout/screens/home_screen.dart';
import 'package:evently_app/features/layout/screens/love_screen.dart';
import 'package:evently_app/features/layout/screens/map_screen.dart';
import 'package:evently_app/features/layout/screens/profile_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LayoutProvider extends ChangeNotifier {
  List<Widget> screens = [
    HomeScreen(),
    MapScreen(),
    LoveScreen(),
    ProfileScreen(),
  ];
  int navIndex = 0;
User get user=>FirebaseAuth.instance.currentUser!;
  void onNavTap(int index) {
    navIndex = index;
    notifyListeners();
  }
}
