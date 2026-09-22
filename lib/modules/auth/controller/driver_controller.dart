import 'package:bus_management/services/api_service.dart';
import 'package:flutter/material.dart';
import '../model/driver_model.dart';

class DriverController {
  final ApiService apiService = ApiService();

  final TextEditingController searchController = TextEditingController();

  // final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // final TextEditingController nameController = TextEditingController();
  // final TextEditingController phoneController = TextEditingController();
  // final TextEditingController emailController = TextEditingController();
  // final TextEditingController licenseController = TextEditingController();


  // Empty lists — data will only be added manually by user
  List<DriverModel> drivers = [];
  List<DriverModel> filteredDrivers = [];

  Future<void> getDrivers() async {
    try {
      drivers = await apiService.getDrivers();
      filteredDrivers = List.from(drivers);
      debugPrint("DRIVERS COUNT: ${drivers.length}",);
      

      debugPrint("TOTAL DRIVERS: ${filteredDrivers.length}");
    } catch (e) {
      debugPrint("GET DRIVER ERROR: $e");

      drivers = [];
      filteredDrivers = [];
    }
  }

  // Future<bool> registerDriver() async {
  //   if (!formKey.currentState!.validate()) {
  //     return false;
  //   }

  //   try {
  //     final driver = DriverModel(
  //       id: "",
  //       name: nameController.text.trim(),
  //       phone: phoneController.text.trim(),
  //       email: emailController.text.trim(),
  //       licenseNumber: licenseController.text.trim(),
  //     );

  //     final success = await apiService.registerDriver(driver);

  //     if (success) {
  //       debugPrint("DRIVER REGISTERED SUCCESSFULLY");

  //       clearFields();

  //       // Refresh driver list from API
  //       await getDrivers();
  //     }

  //     return success;
  //   } catch (e) {
  //     debugPrint("REGISTER DRIVER CONTROLLER ERROR: $e");
  //     return false;
  //   }
  // }


  // void addDriver(DriverModel driver) {
  //   drivers.add(driver);
  //   searchDriver(searchController.text);
  // }

  void searchDriver(String query) {
    if (query.isEmpty) {
      filteredDrivers = List.from(drivers);
      return;
    }

    final searchQuery = query.toLowerCase();

    filteredDrivers = drivers.where((driver) {
      return driver.name.toLowerCase().contains(searchQuery) ||
          driver.phone.contains(query) ||
          driver.email.toLowerCase().contains(searchQuery) ||
          driver.licenseNumber.toLowerCase().contains(searchQuery);
    }).toList();
  }

  void clearSearch() {
    searchController.clear();
    filteredDrivers = List.from(drivers);
  }

  // void clearFields() {
  //   nameController.clear();
  //   phoneController.clear();
  //   emailController.clear();
  //   licenseController.clear();
  // }


  Future<bool> deleteDriver(String id) async {
  try {
    final success = await apiService.deleteDriver(id);

    if (success) {
      await getDrivers();
      debugPrint("DRIVER DELETED SUCCESSFULLY");
      return true;
    }

    debugPrint("DRIVER DELETE FAILED");
    return false;
  } catch (e) {
    debugPrint("DELETE DRIVER CONTROLLER ERROR: $e");
    return false;
  }
}

   void dispose() {
    searchController.dispose();

    
    // nameController.dispose();
    // phoneController.dispose();
    // emailController.dispose();
    // licenseController.dispose();
  }
}