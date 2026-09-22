import 'dart:async';import 'package:geolocator/geolocator.dart';


import 'package:bus_management/modules/auth/model/driver_mode_model.dart';
import 'package:bus_management/services/api_service.dart';




class DriverModeController {
  final List<String> availableBuses = [];

  String? selectedBus;
  String? selectedBusId;

  DriverMode? currentTrip;

  Timer? _timer;

  
  final ApiService apiService = ApiService();

  // --------------------------------------------------
  // SELECT BUS
  // --------------------------------------------------
Future<void> loadDriverData() async {
 final driver = await apiService.getMyDriver();

  if (driver == null) {
    print("Driver data not found");
    return;
  }

  

 if (driver.assignedBusName.isNotEmpty) {
  availableBuses.add(driver.assignedBusName);
  selectedBus = driver.assignedBusName;
  selectedBusId = driver.assignedBusId;
}

  print("DRIVER NAME: ${driver.name}");
  print("ASSIGNED BUS: ${driver.assignedBusName}");
  print("ASSIGNED BUS NUMBER: ${driver.assignedBusNumber}");
}
  void selectBus(String bus) {
    selectedBus = bus;
  }

  // --------------------------------------------------
  // START TRIP
  // --------------------------------------------------

  Future<bool> startTrip() async {
    if (selectedBus == null) {
      return false;
    }

    currentTrip = DriverMode(
      busName: selectedBus!,
      isTripActive: true,
    );

    // Send first GPS update immediately
    await _broadcastLocation();

    // Then update every 20 seconds
    _timer = Timer.periodic(
      const Duration(seconds: 20),
      (timer) {
        _broadcastLocation();
      },
    );

    return true;
  }

  // --------------------------------------------------
  // SIMULATED GPS UPDATE
  // --------------------------------------------------

 Future<void> _broadcastLocation() async {
  if (currentTrip == null ||
      !currentTrip!.isTripActive) {
    return;
  }

  try {
    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );

    currentTrip!.latitude = position.latitude;
    currentTrip!.longitude = position.longitude;
    currentTrip!.lastBroadcastTime = DateTime.now();


    print("REAL GPS LATITUDE: ${position.latitude}");
    print("REAL GPS LONGITUDE: ${position.longitude}");

    if (selectedBusId != null && selectedBusId!.isNotEmpty) {
  final success = await apiService.sendLocation(
    busId: selectedBusId!,
    latitude: position.latitude,
    longitude: position.longitude,
  );

  print("LOCATION SENT TO BACKEND: $success");
}
  } catch (e) {
    print("GPS ERROR: $e");
  }
}

  // --------------------------------------------------
  // STOP TRIP
  // --------------------------------------------------

  void stopTrip() {
    _timer?.cancel();

    _timer = null;

    if (currentTrip != null) {
      currentTrip!.isTripActive = false;
    }
  }

  // --------------------------------------------------
  // GET LAST LATITUDE
  // --------------------------------------------------

  String get latitudeText {
    if (currentTrip?.latitude == null) {
      return "N/A";
    }

    return currentTrip!.latitude!
        .toStringAsFixed(6);
  }

  // --------------------------------------------------
  // GET LAST LONGITUDE
  // --------------------------------------------------

  String get longitudeText {
    if (currentTrip?.longitude == null) {
      return "N/A";
    }

    return currentTrip!.longitude!
        .toStringAsFixed(6);
  }

  // --------------------------------------------------
  // LAST BROADCAST
  // --------------------------------------------------

  String get lastBroadcastText {
    if (currentTrip?.lastBroadcastTime == null) {
      return "N/A";
    }

    final time =
        currentTrip!.lastBroadcastTime!;

    return "${time.hour.toString().padLeft(2, '0')}:"
        "${time.minute.toString().padLeft(2, '0')}:"
        "${time.second.toString().padLeft(2, '0')}";
  }

  // --------------------------------------------------
  // ACTIVE STATUS
  // --------------------------------------------------

  bool get isTripActive {
    return currentTrip?.isTripActive ?? false;
  }

  // --------------------------------------------------
  // DISPOSE
  // --------------------------------------------------

  void dispose() {
    _timer?.cancel();
  }
}