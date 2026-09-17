import 'package:flutter/material.dart';
import '../model/bus_model.dart';
import 'package:bus_management/services/api_service.dart';

class BusController {
  final ApiService apiService = ApiService();

  final TextEditingController searchController =
      TextEditingController();

  List<BusModel> buses = [];
  List<BusModel> filteredBuses = [];

  // GET BUSES FROM API
  Future<void> getBuses() async {
    try {
      debugPrint("========== GET BUSES ==========");

      final apiBuses = await apiService.getBuses();

      buses = apiBuses;
      filteredBuses = List.from(buses);

      debugPrint("TOTAL BUSES: ${buses.length}");
    } catch (e) {
      debugPrint("BUS CONTROLLER ERROR: $e");

      buses = [];
      filteredBuses = [];
    }
  }

  // SEARCH BUS
  void searchBus(String query) {
    final searchQuery = query.trim().toLowerCase();

    if (searchQuery.isEmpty) {
      filteredBuses = List.from(buses);
      return;
    }

    filteredBuses = buses.where((bus) {
      return bus.busName.toLowerCase().contains(searchQuery) ||
          bus.busNumber.toLowerCase().contains(searchQuery);
    }).toList();
  }

  // CLEAR SEARCH
  void clearSearch() {
    searchController.clear();
    filteredBuses = List.from(buses);
  }

  // DISPOSE
  void dispose() {
    searchController.dispose();
  }
}