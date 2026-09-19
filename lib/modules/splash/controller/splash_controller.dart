import 'dart:async';
import 'package:bus_management/core/storage/preferences_service.dart';
import 'package:bus_management/modules/admin/view/admin_view.dart';
import 'package:bus_management/modules/auth/view/driver_mode_view.dart';
import 'package:bus_management/modules/auth/view/login_view.dart';
import 'package:bus_management/modules/auth/view/student_view.dart';
import 'package:flutter/material.dart';


class SplashController {
  final PreferencesService preferencesService = PreferencesService();


  Future<void> startSplash(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 3));
final isLoggedIn = await preferencesService.getLoginState();
    final role = await preferencesService.getRole();
    print("🔐 SPLASH LOGIN STATE: $isLoggedIn");
print("🔐 SPLASH ROLE: $role");

    if (!context.mounted) return;

    if (!isLoggedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LoginView(),
        ),
      );
      return;
    }

    if (role == "Admin") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const AdminView(),
        ),
      );
    } else if (role == "Student") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const StudentView(),
        ),
      );
    } else if (role == "Driver") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => DriverModeView(),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LoginView(),
        ),
      );
    }
  }
}