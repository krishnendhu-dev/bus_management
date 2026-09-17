
import 'package:bus_management/core/storage/preferences_service.dart';
import 'package:bus_management/core/storage/secure_storage_service.dart';
import 'package:bus_management/modules/admin/view/admin_view.dart';
import 'package:bus_management/modules/auth/view/driver_mode_view.dart';



import 'package:bus_management/modules/auth/view/student_view.dart';
import 'package:bus_management/modules/auth/model/login_model.dart';
import 'package:bus_management/services/api_service.dart';
import 'package:bus_management/services/token_service.dart' ;


import 'package:flutter/material.dart';


class LoginController {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final ApiService apiService = ApiService();
  final PreferencesService preferencesService = PreferencesService();
  final SecureStorageService secureStorageService = SecureStorageService();

  LoginModel loginModel = LoginModel();

  bool isPasswordHidden = true;

  String? selectedRole;

  void togglePassword() {
    isPasswordHidden = !isPasswordHidden;
  }

  void selectRole(String? role) {
    selectedRole = role;
  }

  void fillAdminLogin() {
    emailController.text = "admin@gmail.com";
    passwordController.text = "admin123";
    selectedRole = "Admin";
  }

  void fillStudentLogin() {
    emailController.text = "ameena@gmail.com";
    passwordController.text = "ameena123";
    selectedRole = "Student";
  }
  void fillDriverLogin() {
  emailController.text = "riyas@gmail.com";
  passwordController.text = "riyas123";
  selectedRole = "Driver";
}

  bool validate() {
    if (!formKey.currentState!.validate()) {
      return false;
    }

    if (selectedRole == null) {
      return false;
    }

    loginModel.email = emailController.text;
    loginModel.password = passwordController.text;

    return true;
  }

  // Navigation
  Future<void> login(BuildContext context) async {
    if (!validate()) {
      return;
    }

    try {
      final result = await apiService.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      print("LOGIN RESULT: $result");

      if (result != null) {
        final token = result["token"];

        if (token != null && token.toString().isNotEmpty) {
          await secureStorageService.saveToken(token.toString());
          print("TOKEN SAVED SECURELY");

          await preferencesService.saveLoginState(true);
          await preferencesService.saveRole(selectedRole!);

          print("LOGIN STATE SAVED: true");
          print("ROLE SAVED: $selectedRole");

          await testPreferences();
          

          final userId = result["userId"];
          

if (userId != null && userId.toString().isNotEmpty) {
  await secureStorageService.saveUserId(userId.toString());
   print("USER ID SAVED SECURELY: $userId");
}

          

          if (!context.mounted) return;

          print("SELECTED ROLE: $selectedRole");

          print("🔥 BEFORE DRIVER IF");

          if (selectedRole == "Admin") {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AdminView()),
            );
          } else if (selectedRole == "Student") {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const StudentView()),
            );
          

          } else if (selectedRole == "Driver") {
  print("🔥 DRIVER NAVIGATION CALLED");
  print("🔥 CONTEXT MOUNTED: ${context.mounted}");

  if (!context.mounted) return;

  await Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) {
        print("🔥🔥 DRIVER BUILDER CALLED");
        return  DriverModeView();// Forces fresh initState execution
      },
    ),
  );
}
        } else {
          if (!context.mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Login successful but token not found"),
            ),
          );
        }

      } else {
        if (!context.mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Invalid email or password")),
        );
      }
    } catch (e) {
      print("LOGIN ERROR: $e");

      if (!context.mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login error: $e")));
    }
  }

  Future<void> testPreferences() async {
  final isLoggedIn = await preferencesService.getLoginState();
  final role = await preferencesService.getRole();

  print("SAVED LOGIN STATE: $isLoggedIn");
  print("SAVED ROLE: $role");
}

  void dispose() {
    emailController.dispose();
    passwordController.dispose();
  }
}
