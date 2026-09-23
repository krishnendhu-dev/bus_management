import 'dart:convert';
import 'package:bus_management/modules/auth/model/student_model.dart';
import 'package:bus_management/modules/auth/model/tracking_model.dart';
import 'package:bus_management/services/token_service.dart' as token_service;
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';


import 'package:bus_management/modules/auth/model/bus_model.dart';
import 'package:bus_management/modules/auth/model/driver_model.dart';
import 'package:bus_management/modules/auth/model/route_model.dart';



import 'package:flutter/material.dart';





class ApiService {
  final String baseUrl = "https://scanntek-test-ezexbeffcuh4ckaj.southindia-01.azurewebsites.net";

  Future<Map<String, dynamic>?> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/api/Auth/login"),
        headers: {
          "content-Type": "application/json"
          },
        body: jsonEncode({"email": email, "password": password}),
      );
      print("Status Code: ${response.statusCode}");
      print("Response: ${response.body}");

       if (response.statusCode == 200) {
        final result = jsonDecode(response.body);

       if(result["success"] == true) {
        return result["data"];
        }
       }

       return null;
      }
      catch (e) {
      print("API Error: $e");
      return null;
      }
      
    }
    
  
  Future<bool> registerStudent(Student student) async {
  try {
    final token = await token_service.TokenService.getToken();

    if (token == null || token.isEmpty) {
      debugPrint("Token not found");
      return false;
    }

    final url = Uri.parse("$baseUrl/api/Student");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "name": student.name,
        "admissionNumber": student.admissionNumber,
        "department": student.department,
        "email": student.email,
        "phone": student.phone,
        "password": student.password,
       "assignedBusId": student.assignedBusId,
        "assignedRouteId": student.assignedRouteId,
        "assignedStopId": student.assignedStopId,
        "totalAmount": student.totalAmount,
        "paidAmount": student.paidAmount,
        "fees": {
          "totalAmount": student.totalAmount,
          "paidAmount": student.paidAmount,
        },
      }),
    );

    debugPrint("REGISTER STUDENT STATUS: ${response.statusCode}");
    debugPrint("REGISTER STUDENT RESPONSE: ${response.body}");

    return response.statusCode == 201;
  } catch (e) {
    debugPrint("REGISTER STUDENT ERROR: $e");
    return false;
  }
}
Future<List<BusModel>> getBuses() async {
  try {
    final token = await token_service.TokenService.getToken();

    final box = Hive.box<BusModel>('buses');

    // Token not available → use Hive
    if (token == null || token.isEmpty) {
      debugPrint("BUS API: Token not found");
      debugPrint("GETTING BUSES FROM HIVE");
      debugPrint("HIVE CACHED BUSES: ${box.values.length}");

      return box.values.whereType<BusModel>().toList();
    }

    final url = Uri.parse("$baseUrl/api/Bus");

    debugPrint("========== GET BUSES ==========");
    debugPrint("URL: $url");

    final response = await http.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    debugPrint("BUS STATUS CODE: ${response.statusCode}");
    debugPrint("BUS RESPONSE: ${response.body}");

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      final List data = decoded["data"] ?? [];

      final buses = data
          .map(
            (json) => BusModel.fromJson(
              json as Map<String, dynamic>,
            ),
          )
          .toList();

      // Save API data to Hive
      for (final bus in buses) {
        await box.put(bus.id, bus);
      }

      debugPrint("BUSES SAVED TO HIVE: ${buses.length}");

      return buses;
    }

    // API failed → use Hive
    debugPrint(
      "FAILED TO GET BUSES: ${response.statusCode}",
    );

    debugPrint("GETTING BUSES FROM HIVE");

    return box.values.whereType<BusModel>().toList();
} catch (e) {
  // API error → use Hive
  debugPrint("GET BUSES ERROR: $e");
  debugPrint("GETTING BUSES FROM HIVE");

  final box = Hive.box<BusModel>('buses');

  debugPrint("HIVE CACHED BUSES: ${box.values.length}");

  return box.values.whereType<BusModel>().toList();
}
}
Future<bool> registerBus({
  required String busNumber,
  required String busName,
  required int capacity,
  String? driverId,
  String? routeId,
}) async {
  try {
    final token = await token_service.TokenService.getToken();

     if (token == null || token.isEmpty) {
      debugPrint("BUS REGISTER: Token not found");
      return false;
    }

    final url = Uri.parse("$baseUrl/api/Bus");

    final requestBody = jsonEncode({
      "busNumber": busNumber,
      "busName": busName,
      "capacity": capacity,
      "driverId": driverId,
      "routeId": routeId,
    });

    debugPrint("========== REGISTER BUS ==========");
    debugPrint("URL: $url");
    debugPrint("REQUEST BODY: $requestBody");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: requestBody,
    );

    debugPrint("BUS REGISTER STATUS: ${response.statusCode}");
    debugPrint("BUS REGISTER RESPONSE: ${response.body}");
    debugPrint("==================================");

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    }

    return false;
  } catch (e) {
    debugPrint("REGISTER BUS ERROR: $e");
    return false;
  }
}




Future<List<RouteModel>> getRoutes() async {
  try {
    final token = await token_service.TokenService.getToken();

    if (token == null || token.isEmpty) {
      debugPrint("Token not found");
      return [];
    }

    final url = Uri.parse("$baseUrl/api/Route");

    final response = await http.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    debugPrint("ROUTE STATUS: ${response.statusCode}");
    debugPrint("ROUTE RESPONSE: ${response.body}");

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      final List data = decoded["data"] ?? [];

      return data
          .map(
            (json) => RouteModel.fromJson(
              json as Map<String, dynamic>,
            ),
          )
          .toList();
    }

    // debugPrint(
    //   "Failed to load routes: ${response.statusCode}",
    // );

    return [];
  } catch (e) {
    debugPrint("GET ROUTES ERROR: $e");
    return [];
  }
}

Future<List<Student>> getStudents() async {
  try {
    final token = await token_service.TokenService.getToken();

    if (token == null || token.isEmpty) {
      debugPrint("Token not found");
      return [];
    }

    final url = Uri.parse("$baseUrl/api/Student");

    final response = await http.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    debugPrint("STUDENT STATUS: ${response.statusCode}");
    debugPrint("STUDENT RESPONSE: ${response.body}");

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final List data = decoded["data"] ?? [];

      return data
          .map(
            (json) => Student.fromJson(
              json as Map<String, dynamic>,
            ),
          )
          .toList();
    }

    return [];
  } catch (e) {
    debugPrint("GET STUDENTS ERROR: $e");
    return [];
  }
}

    Future<bool> registerRoute(RouteModel route) async {
  try {
    final token = await token_service.TokenService.getToken();

    if (token == null || token.isEmpty) {
      debugPrint("ROUTE REGISTER: Token not found");
      return false;
    }

    final url = Uri.parse("$baseUrl/api/Route");

    final requestBody = jsonEncode(route.toJson());

    debugPrint("========== REGISTER ROUTE ==========");
    debugPrint("URL: $url");
    debugPrint("REQUEST BODY:");
    debugPrint(requestBody);

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode(route.toJson()),
    );

    debugPrint("ROUTE STATUS CODE: ${response.statusCode}");
    debugPrint("ROUTE RESPONSE: ${response.body}");
    debugPrint("====================================");

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    }

    return false;
  } catch (e) {
    debugPrint("REGISTER ROUTE ERROR: $e");
    return false;
  }
}


Future<bool> addBus({
   required String busNumber,
   required String busName,
   required int capacity,
  required String driverId,
  
}) async {
  try {
    final token = await token_service.TokenService.getToken();
  
    if (token == null || token.isEmpty) {
      debugPrint("Token is null");
      return false;
    }

    final url = Uri.parse(
      "$baseUrl/api/Bus",
    );

    final body = {
     "busName": busName,
      "busNumber": busNumber,
      "capacity": capacity,
      "driverId": driverId,
      
    };

    debugPrint("========== ADD BUS API ==========");
    debugPrint("URL: $url");
    debugPrint("BODY: ${jsonEncode(body)}");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode(body),
    );

    debugPrint("STATUS CODE: ${response.statusCode}");
    debugPrint("RESPONSE: ${response.body}");

    if (response.statusCode == 200 ||
        response.statusCode == 201) {
      return true;
    }

    return false;
  } catch (e) {
    debugPrint("ADD BUS API ERROR: $e");
    return false;
  }
}


  Future<List<DriverModel>> getDrivers() async {
    try {
      final token = await token_service.TokenService.getToken();

      if (token == null || token.isEmpty) {
        debugPrint("Token not found");
        return [];
      }

      final url = Uri.parse("$baseUrl/api/Driver");

      debugPrint("========== GET DRIVERS ==========");
      debugPrint("URL: $url");

      final response = await http.get(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      debugPrint("STATUS CODE: ${response.statusCode}");
      debugPrint("RESPONSE: ${response.body}");

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        final List data = decoded["data"] ?? [];

        return data
            .map(
              (json) => DriverModel.fromJson(
                json as Map<String, dynamic>,
              ),
            )
            .toList();
      }

      return [];
    } catch (e) {
      debugPrint("GET DRIVERS ERROR: $e");
      return [];
    }
  }

Future<DriverModel?> getMyDriver() async {
  try {
    final token = await token_service.TokenService.getToken();

    if (token == null || token.isEmpty) {
      debugPrint("Token not found");
      return null;
    }

    final response = await http.get(
      Uri.parse("$baseUrl/api/Driver/me"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    print("🔥 GET MY DRIVER STATUS: ${response.statusCode}");
    print("🔥 GET MY DRIVER BODY: ${response.body}");

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      final data = jsonResponse["data"] ?? jsonResponse;

      return DriverModel.fromJson(data);
    }
  } catch (e) {
    print("❌ GET MY DRIVER ERROR: $e");
  }

  return null;
}


Future<bool> registerDriver(DriverModel driver) async {
  try {
    final token = await token_service.TokenService.getToken();

    if (token == null || token.isEmpty) {
      debugPrint("DRIVER REGISTER: Token not found");
      return false;
    }

    final url = Uri.parse("$baseUrl/api/Driver");

    final requestBody = jsonEncode(driver.toJson());

    debugPrint("========== REGISTER DRIVER ==========");
    debugPrint("URL: $url");
    debugPrint("REQUEST BODY: $requestBody");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: requestBody,
    );

    debugPrint("DRIVER STATUS CODE: ${response.statusCode}");
    debugPrint("DRIVER RESPONSE: ${response.body}");
    debugPrint("=====================================");

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    }

    return false;
  } catch (e) {
    debugPrint("REGISTER DRIVER ERROR: $e");
    return false;
  }
}

Future<bool> updateDriver({
  required String id,
  required String name,
  required String phone,
  required String email,
  required String licenseNumber,
  required String assignedBusId,
}) async {
  try {
    final token = await token_service.TokenService.getToken();

    if (token == null || token.isEmpty) {
      debugPrint("DRIVER UPDATE: Token not found");
      return false;
    }

    final url = Uri.parse("$baseUrl/api/Driver/$id");

    final requestBody = jsonEncode({
      "name": name,
      "phone": phone,
      "email": email,
      "licenseNumber": licenseNumber,
      "assignedBusId": assignedBusId,
    });

    debugPrint("========== UPDATE DRIVER ==========");
    debugPrint("URL: $url");
    debugPrint("REQUEST BODY: $requestBody");

    final response = await http.put(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: requestBody,
    );

    debugPrint("DRIVER UPDATE STATUS: ${response.statusCode}");
    debugPrint("DRIVER UPDATE RESPONSE: ${response.body}");
    debugPrint("===================================");

    if (response.statusCode == 200) {
      return true;
    }

    return false;
  } catch (e) {
    debugPrint("UPDATE DRIVER ERROR: $e");
    return false;
  }
}

Future<bool> deleteDriver(String id) async {
  try {
    final token = await token_service.TokenService.getToken();

    if (token == null || token.isEmpty) {
      debugPrint("DRIVER DELETE: Token not found");
      return false;
    }

    final url = Uri.parse("$baseUrl/api/Driver/$id");

    debugPrint("========== DELETE DRIVER ==========");
    debugPrint("URL: $url");

    final response = await http.delete(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    debugPrint("DRIVER DELETE STATUS: ${response.statusCode}");
    debugPrint("DRIVER DELETE RESPONSE: ${response.body}");
    debugPrint("===================================");

    if (response.statusCode == 200 || response.statusCode == 204) {
      return true;
    }

    return false;
  } catch (e) {
    debugPrint("DELETE DRIVER ERROR: $e");
    return false;
  }
}

Future<bool> sendLocation({
  required String busId,
  required double latitude,
  required double longitude,
}) async {
  try {
    final token = await token_service.TokenService.getToken();

    if (token == null || token.isEmpty) {
      debugPrint("TRACKING: Token not found");
      return false;
    }

    final url = Uri.parse("$baseUrl/api/Tracking/location");

    final requestBody = jsonEncode({
      "busId": busId,
      "latitude": latitude,
      "longitude": longitude,
    });

    debugPrint("========== SEND LOCATION ==========");
    debugPrint("URL: $url");
    debugPrint("REQUEST BODY: $requestBody");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: requestBody,
    );

    debugPrint("TRACKING STATUS: ${response.statusCode}");
    debugPrint("TRACKING RESPONSE: ${response.body}");
    debugPrint("===================================");

    if (response.statusCode == 200 ||
        response.statusCode == 201) {
      return true;
    }

    return false;
  } catch (e) {
    debugPrint("SEND LOCATION ERROR: $e");
    return false;
  }
}

Future<TrackingModel?> getBusTracking(String busId) async {
  try {
    final token = await token_service.TokenService.getToken();

    if (token == null || token.isEmpty) {
      debugPrint("TRACKING: Token not found");
      return null;
    }

    final url = Uri.parse("$baseUrl/api/Tracking/bus/$busId");

    final response = await http.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    debugPrint("========== GET BUS TRACKING ==========");
    debugPrint("URL: $url");
    debugPrint("TRACKING STATUS: ${response.statusCode}");
    debugPrint("TRACKING RESPONSE: ${response.body}");
    debugPrint("======================================");

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      final data = decoded["data"];

      if (data != null) {
        return TrackingModel.fromJson(data);
      }
    }

    return null;
  } catch (e) {
    debugPrint("GET BUS TRACKING ERROR: $e");
    return null;
  }
}

Future<TrackingModel?> getMyBusTracking() async {
  try {
    final token = await token_service.TokenService.getToken();

    if (token == null || token.isEmpty) {
      debugPrint("MY BUS TRACKING: Token not found");
      return null;
    }

    final url = Uri.parse("$baseUrl/api/Tracking/my-bus");

    final response = await http.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    debugPrint("========== GET MY BUS TRACKING ==========");
    debugPrint("URL: $url");
    debugPrint("STATUS: ${response.statusCode}");
    debugPrint("RESPONSE: ${response.body}");
    debugPrint("=========================================");

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final data = decoded["data"];

      if (data != null) {
        return TrackingModel.fromJson(data);
      }
    }

    return null;
  } catch (e) {
    debugPrint("GET MY BUS TRACKING ERROR: $e");
    return null;
  }
}
}