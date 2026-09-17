class DriverModel {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String password;
  final String licenseNumber;
  final String assignedBusId;
final String assignedBusName;
final String assignedBusNumber;
final String assignedRouteId;
final String assignedRouteName;

  DriverModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.password,
    required this.licenseNumber,
    required this.assignedBusId,
required this.assignedBusName,
required this.assignedBusNumber,
required this.assignedRouteId,
required this.assignedRouteName,
  });

 factory DriverModel.fromJson(Map<String, dynamic> json) {
    return DriverModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      licenseNumber: json['licenseNumber'] ?? '',
      password:  '',
      assignedBusId: json['assignedBusId'] ?? '',
assignedBusName: json['assignedBusName'] ?? '',
assignedBusNumber: json['assignedBusNumber'] ?? '',
assignedRouteId: json['assignedRouteId'] ?? '',
assignedRouteName: json['assignedRouteName'] ?? '',
     
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      
      "phone": phone,
      "email": email,
      "password": password,
      "licenseNumber": licenseNumber,
    };
  }
}