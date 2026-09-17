// import 'package:bus_management/modules/auth/model/driver_model.dart';
// import 'package:bus_management/services/api_service.dart';
// import 'package:flutter/material.dart';

// class AddDriverController {
//   final formKey = GlobalKey<FormState>();

//   final ApiService apiService = ApiService();


//   final nameController = TextEditingController();
//   final phoneController = TextEditingController();
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   final licenseController = TextEditingController();

//   bool validate() {
//     return formKey.currentState?.validate() ?? false;
//   }

//   Future<bool> registerDriver() async {
//     // Check validation
//     if (!validate()) {
//       return false;
//     }

//     try {
//       // Create DriverModel from text fields
//       final driver = DriverModel(
//         id: "",
//         name: nameController.text.trim(),
//         phone: phoneController.text.trim(),
//         email: emailController.text.trim(),
//         licenseNumber: licenseController.text.trim(),
//         password: passwordController.text.trim(),
//         assignedBusId: "",
//         assignedBusName: "",
//         assignedBusNumber: "",
//         assignedRouteId: "",
//         assignedRouteName: "",

//       );

//       // Send driver to API
//       final success = await apiService.registerDriver(driver);

//       if (success) {
//         debugPrint("DRIVER REGISTERED SUCCESSFULLY");

//         // Clear fields
//         nameController.clear();
//         phoneController.clear();
//         emailController.clear();
//         passwordController.clear();
//         licenseController.clear();
//       }

//       return success;
//     } catch (e) {
//       debugPrint("ADD DRIVER CONTROLLER ERROR: $e");
//       return false;
//     }
//   }

//   // Dispose
//   void dispose() {
//     nameController.dispose();
//     phoneController.dispose();
//     emailController.dispose();
//     passwordController.dispose();
//     licenseController.dispose();
//   }
// }


import 'package:bus_management/modules/auth/model/driver_model.dart';
import 'package:bus_management/services/api_service.dart';
import 'package:flutter/material.dart';

class AddDriverController {
  final formKey = GlobalKey<FormState>();

  final ApiService apiService = ApiService();


  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final licenseController = TextEditingController();

  bool validate() {
    return formKey.currentState?.validate() ?? false;
  }

  Future<bool> registerDriver() async {
    // Check validation
    if (!validate()) {
      return false;
    }

    try {
      // Create DriverModel from text fields
      final driver = DriverModel(
        id: "",
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
        email: emailController.text.trim(),
        licenseNumber: licenseController.text.trim(),
        password: passwordController.text.trim(),
        assignedBusId: "",
        assignedBusName: "",
        assignedBusNumber: "",
        assignedRouteId: "",
        assignedRouteName: "",

      );

      // Send driver to API
      final success = await apiService.registerDriver(driver);

      if (success) {
        debugPrint("DRIVER REGISTERED SUCCESSFULLY");

        // Clear fields
        nameController.clear();
        phoneController.clear();
        emailController.clear();
        passwordController.clear();
        licenseController.clear();
      }

      return success;
    } catch (e) {
      debugPrint("ADD DRIVER CONTROLLER ERROR: $e");
      return false;
    }
  }

  // Dispose
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    licenseController.dispose();
  }
}