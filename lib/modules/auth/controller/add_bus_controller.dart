import 'package:bus_management/modules/auth/model/driver_model.dart';
import 'package:flutter/material.dart';
import 'package:bus_management/services/api_service.dart';

class AddBusController {
  final formKey = GlobalKey<FormState>();

  final licenseController = TextEditingController();
  final nameController = TextEditingController();
  final capacityController = TextEditingController();

  final ApiService apiService = ApiService();

  DriverModel? selectedDriver;

  List<DriverModel> drivers = [];

  void selectDriver(DriverModel? driver) {
    selectedDriver = driver;
  }

  bool validate() {
    return formKey.currentState?.validate() ?? false;
  }

  Future<bool> registerBus() async {
    if (!validate()) {
      return false;
    }

    try {
      final success = await apiService.registerBus(
        busNumber: licenseController.text.trim(),
        busName: nameController.text.trim(),
        capacity: int.parse(capacityController.text.trim()),
        driverId: selectedDriver?.id,
        routeId: null,
      );

      if (success) {
        debugPrint("BUS REGISTRATION SUCCESSFUL");
        return true;
      }

      debugPrint("BUS REGISTRATION FAILED");
      return false;
    } catch (e) {
      debugPrint("REGISTER BUS ERROR: $e");
      return false;
    }
  }

  Future<void> loadDrivers() async {
    try {
      drivers = await apiService.getDrivers();

      debugPrint("ADD BUS - DRIVERS LOADED: ${drivers.length}");

      for (var driver in drivers) {
        debugPrint("DRIVER: ${driver.name} | ID: ${driver.id}");
      }
    } catch (e) {
      debugPrint("LOAD DRIVERS ERROR: $e");
      drivers = [];
    }
  }

  void dispose() {
    licenseController.dispose();
    nameController.dispose();
    capacityController.dispose();
  }
}