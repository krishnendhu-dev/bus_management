import 'package:bus_management/modules/auth/model/bus_model.dart';
import 'package:bus_management/modules/auth/model/driver_model.dart';
import 'package:bus_management/services/api_service.dart';
import 'package:flutter/material.dart';

class EditDriverController {
  final ApiService apiService = ApiService();

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final licenseController = TextEditingController();

  List<BusModel> buses = [];
  String? selectedBusId;

  String driverId = '';

  Future<void> loadBuses() async {
    try {
      buses = await apiService.getBuses();

      debugPrint("EDIT DRIVER BUS COUNT: ${buses.length}");
    } catch (e) {
      debugPrint("LOAD BUSES ERROR: $e");
      buses = [];
    }
  }

  void setDriver(DriverModel driver) {
    driverId = driver.id;

    nameController.text = driver.name;
    phoneController.text = driver.phone;
    emailController.text = driver.email;
    licenseController.text = driver.licenseNumber;

    selectedBusId =
        driver.assignedBusId.isEmpty ? null : driver.assignedBusId;
  }

  bool validate() {
    return formKey.currentState?.validate() ?? false;
  }

  Future<bool> updateDriver() async {
    if (!validate()) {
      return false;
    }

    try {
      final success = await apiService.updateDriver(
        id: driverId,
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
        email: emailController.text.trim(),
        licenseNumber: licenseController.text.trim(),
        assignedBusId: selectedBusId ?? '',
      );

      if (success) {
        debugPrint("DRIVER UPDATED SUCCESSFULLY");
      }

      return success;
    } catch (e) {
      debugPrint("UPDATE DRIVER CONTROLLER ERROR: $e");
      return false;
    }
  }

  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    licenseController.dispose();
  }
}