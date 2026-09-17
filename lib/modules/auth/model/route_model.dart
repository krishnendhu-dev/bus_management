class LocationModel {
  String name;
  double latitude;
  double longitude;

  LocationModel({
    required this.name,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "latitude": latitude,
      "longitude": longitude,
    };
  }

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      name: json["name"]?.toString() ?? "",
      latitude: (json["latitude"] ?? 0).toDouble(),
      longitude: (json["longitude"] ?? 0).toDouble(),
    );
  }
}


class StopModel {
  String stopId;
  String stopName;
  double latitude;
  double longitude;

  StopModel({
    required this.stopId,
    required this.stopName,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toJson() {
    return {
      "stopId": stopId,
      "stopName": stopName,
      "latitude": latitude,
      "longitude": longitude,
    };
  }

  factory StopModel.fromJson(Map<String, dynamic> json) {
    return StopModel(
      stopId: json["stopId"]?.toString() ?? "",
      stopName: json["stopName"]?.toString() ?? "",
      latitude: (json["latitude"] ?? 0).toDouble(),
      longitude: (json["longitude"] ?? 0).toDouble(),
    );
  }
}


class RouteModel {
  String? id;
  String routeName;
  String timing;
  String? busId;

  LocationModel origin;
  LocationModel destination;

  List<StopModel> stops;

  String startLocation;
  String destinationName;

  RouteModel({
    this.id,
    required this.routeName,
    required this.timing,
    this.busId,
    required this.origin,
    required this.destination,
    required this.stops,
    required this.startLocation,
    required this.destinationName,
  });

  Map<String, dynamic> toJson() {
    return {
      "routeName": routeName,
      "timing": timing,
      "busId": busId,
      "origin": origin.toJson(),
      "destination": destination.toJson(),
      "stops": stops.map((stop) => stop.toJson()).toList(),
      "startLocation": startLocation,
      "destinationName": destinationName,
    };
  }

  factory RouteModel.fromJson(Map<String, dynamic> json) {
    return RouteModel(
      id: json["id"]?.toString(),
      routeName: json["routeName"]?.toString() ?? "",
      timing: json["timing"]?.toString() ?? "",
      busId: json["busId"]?.toString(),
      origin: LocationModel.fromJson(
        json["origin"] ?? {},
      ),
      destination: LocationModel.fromJson(
        json["destination"] ?? {},
      ),
      stops: (json["stops"] as List? ?? [])
          .map(
            (stop) => StopModel.fromJson(stop),
          )
          .toList(),
      startLocation: json["startLocation"]?.toString() ?? "",
      destinationName:
          json["destinationName"]?.toString() ?? "",
    );
  }
}