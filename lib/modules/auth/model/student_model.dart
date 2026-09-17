class Student {
  String name;
  String admissionNumber;
  String department;
  String email;
  String phone;
  String password;

  double totalAmount;
  double paidAmount;

  String bus;
  String route;

  String assignedBusId;
  String assignedRouteId;
  String assignedStopId; 

  Student({
    required this.name,
    required this.admissionNumber,
    required this.department,
    required this.email,
    required this.phone,
    required this.password,
    required this.totalAmount,
    required this.paidAmount,
    required this.bus,
    required this.route,
    this.assignedBusId = "",
    this.assignedRouteId = "",
    this.assignedStopId = "",
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    final fees = json["fees"] ?? {};

    return Student(
      name: json["name"]?.toString() ?? "",
      admissionNumber: json["admissionNumber"]?.toString() ?? "",
      department: json["department"]?.toString() ?? "",
      email: json["email"]?.toString() ?? "",
      phone: json["phone"]?.toString() ?? "",
      password: "",
      totalAmount: (fees["totalAmount"] ?? 0).toDouble(),
      paidAmount: (fees["paidAmount"] ?? 0).toDouble(),
      bus: json["assignedBusNumber"]?.toString() ?? "",
      route: json["assignedRouteName"]?.toString() ?? "",
      assignedBusId: json["assignedBusId"]?.toString() ?? "",
      assignedRouteId: json["assignedRouteId"]?.toString() ?? "",
      assignedStopId: json["assignedStopId"]?.toString() ?? "",
    );
  }

  double get pendingAmount {
    return totalAmount - paidAmount;
  }

  String get paymentStatus {
    if (paidAmount == 0) {
      return "Pending";
    }

    if (paidAmount >= totalAmount) {
      return "Paid";
    }

    return "Partial";
  }
}