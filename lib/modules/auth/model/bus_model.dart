import 'package:hive/hive.dart';


@HiveType(typeId: 0)
class BusModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String busNumber;

  @HiveField(2)
  final String busName;

  @HiveField(3)
  final int capacity;

  @HiveField(4)
  final String? driverId;
  
  @HiveField(5)
  final String? routeId;

  BusModel({
    required this.id,
    required this.busNumber,
    required this.busName,
    required this.capacity,
    this.driverId,
    this.routeId,
  });

  factory BusModel.fromJson(Map<String, dynamic> json) {
    return BusModel(
      id: json['id']?.toString() ?? '',
      busNumber: json['busNumber']?.toString() ?? '',
      busName: json['busName']?.toString() ?? '',
       capacity: int.tryParse(
            json['capacity']?.toString() ?? '0',
          ) ??
          0,
          driverId: json['driverId']?.toString(),
          routeId: json['routeId']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "busNumber": busNumber,
      "busName":busName,
      "capacity": capacity,
      "driverId": driverId,
      "routeId": routeId,
    };
  }
}