class TrackingStop {
  final int order;
  final String stopId;
  final String stopName;
  final double latitude;
  final double longitude;
  final String stopType;
  final String label;

  TrackingStop({
    required this.order,
    required this.stopId,
    required this.stopName,
    required this.latitude,
    required this.longitude,
    required this.stopType,
    required this.label,
  });

  factory TrackingStop.fromJson(Map<String, dynamic> json) {
    return TrackingStop(
      order: json["order"] ?? 0,
      stopId: json["stopId"]?.toString() ?? "",
      stopName: json["stopName"]?.toString() ?? "",
      latitude:
          double.tryParse(json["latitude"]?.toString() ?? "0") ?? 0,
      longitude:
          double.tryParse(json["longitude"]?.toString() ?? "0") ?? 0,
      stopType: json["stopType"]?.toString() ?? "",
      label: json["label"]?.toString() ?? "",
    );
  }
}

class TrackingModel {
  final String busId;
  final String busName;
  final String busNumber;
  final String tripStatus;
  final bool isLive;
  final String statusMessage;
  final double busLatitude;
  final double busLongitude;
  final String currentStopId;
  final String currentStopName;
  final int? etaMinutes;
  final double? distanceKm;
  final List<TrackingStop> routeStops;

  TrackingModel({
    required this.busId,
    required this.busName,
    required this.busNumber,
    required this.tripStatus,
    required this.isLive,
    required this.statusMessage,
    required this.busLatitude,
    required this.busLongitude,
    required this.currentStopId,
    required this.currentStopName,
    this.etaMinutes,
    this.distanceKm,
    required this.routeStops,
  });

  factory TrackingModel.fromJson(Map<String, dynamic> json) {
    final List stops = json["routeStops"] ?? [];

    return TrackingModel(
      busId: json["busId"]?.toString() ?? "",
      busName: json["busName"]?.toString() ?? "",
      busNumber: json["busNumber"]?.toString() ?? "",
      tripStatus: json["tripStatus"]?.toString() ?? "",
      isLive: json["isLive"] ?? false,
      statusMessage: json["statusMessage"]?.toString() ?? "",
      busLatitude:
          double.tryParse(json["busLatitude"]?.toString() ?? "0") ?? 0,
      busLongitude:
          double.tryParse(json["busLongitude"]?.toString() ?? "0") ?? 0,
      currentStopId: json["currentStopId"]?.toString() ?? "",
      currentStopName: json["currentStopName"]?.toString() ?? "",
      etaMinutes: json["etaMinutes"],
      distanceKm:
          double.tryParse(json["distanceKm"]?.toString() ?? ""),
      routeStops: stops
          .map(
            (stop) => TrackingStop.fromJson(
              stop as Map<String, dynamic>,
            ),
          )
          .toList(),
    );
  }
}