class DriverMode {
  String busName;
  bool isTripActive;

  double? latitude;
  double? longitude;

  DateTime? lastBroadcastTime;

  DriverMode({
    required this.busName,
    this.isTripActive = false,
    this.latitude,
    this.longitude,
    this.lastBroadcastTime,
  });
}