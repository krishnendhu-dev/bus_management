import 'package:bus_management/modules/auth/model/student_model.dart';
import 'package:flutter/material.dart';


class AddStudentController {
  final nameController = TextEditingController();
  final admissionController = TextEditingController();
  final departmentController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  final totalAmountController = TextEditingController();
  final paidAmountController = TextEditingController();

  String selectedBus = "";
String? selectedBusId;
  String selectedRoute = "";
String? selectedRouteId;
String? selectedStopId;

  Student createStudent() {
    return Student(
      name: nameController.text.trim(),
      admissionNumber: admissionController.text.trim(),
      department: departmentController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      password: passwordController.text.trim(),

      totalAmount:
          double.tryParse(
                totalAmountController.text.trim(),
              ) ??
              0,

      paidAmount:
          double.tryParse(
                paidAmountController.text.trim(),
              ) ??
              0,
bus: selectedBus,
route: selectedRoute,

assignedBusId: selectedBusId ?? "",
assignedRouteId: selectedRouteId ?? "",
assignedStopId: selectedStopId ?? "",
    );
  }

  bool validate() {
    if (nameController.text.trim().isEmpty) {
      return false;
    }

    if (admissionController.text.trim().isEmpty) {
      return false;
    }

    if (departmentController.text.trim().isEmpty) {
      return false;
    }

    if (emailController.text.trim().isEmpty) {
      return false;
    }

    if (phoneController.text.trim().isEmpty) {
      return false;
    }

    if (passwordController.text.trim().isEmpty) {
      return false;
    }

    return true;
  }

  void dispose() {
    nameController.dispose();
    admissionController.dispose();
    departmentController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();

    totalAmountController.dispose();
    paidAmountController.dispose();
  }
}