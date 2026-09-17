


import 'package:bus_management/modules/auth/model/admin_model.dart';

class AdminController {

  AdminModel getAdminData() {

    return AdminModel(
      totalBuses: 4,
      totalRoutes: 4,
      totalDrivers: 4,
      allocatedRiders: 14,
    );
  }

  void logout() {
    // Logout logic will be added here
  }
}