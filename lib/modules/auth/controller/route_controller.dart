import 'package:bus_management/services/api_service.dart';
import 'package:flutter/material.dart';
import '../model/route_model.dart';

class RouteController extends ChangeNotifier {
  final ApiService apiService = ApiService();

  final List<RouteModel> _routes = [];

  List<RouteModel> get routes => List.unmodifiable(_routes);

  // ================================
  // GET ROUTES
  // ================================
  Future<void> getRoutes() async {
    try {
      final apiRoutes = await apiService.getRoutes();

      _routes.clear();
      _routes.addAll(apiRoutes);

      debugPrint("TOTAL ROUTES: ${_routes.length}");

      notifyListeners();
    } catch (e) {
      debugPrint("GET ROUTES CONTROLLER ERROR: $e");
    }
  }

  // ================================
  // REGISTER ROUTE
  // ================================
  Future<bool> registerRoute(RouteModel route) async {
    try {
      final success = await apiService.registerRoute(route);

      if (success) {
        debugPrint("ROUTE REGISTERED SUCCESSFULLY");

        // Refresh routes from API
        await getRoutes();

        notifyListeners();
      }

      return success;
    } catch (e) {
      debugPrint("REGISTER ROUTE CONTROLLER ERROR: $e");
      return false;
    }
  }

  // ================================
  // DELETE ROUTE (LOCAL ONLY FOR NOW)
  // ================================
  void deleteRoute(RouteModel route) {
    _routes.remove(route);
    notifyListeners();
  }

  // ================================
  // UPDATE ROUTE (LOCAL ONLY FOR NOW)
  // ================================
  void updateRoute(
    RouteModel oldRoute,
    RouteModel newRoute,
  ) {
    final index = _routes.indexOf(oldRoute);

    if (index != -1) {
      _routes[index] = newRoute;
      notifyListeners();
    }
  }

  // ================================
  // CLEAR ROUTES
  // ================================
  void clearRoutes() {
    _routes.clear();
    notifyListeners();
  }
}