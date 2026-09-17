// class DashboardModel {
//   final int totalBuses;
//   final int totalRoutes;
//   final int totalDrivers;
//   final int allocatedRiders;

//   DashboardModel({
//     required this.totalBuses,
//     required this.totalRoutes,
//     required this.totalDrivers,
//     required this.allocatedRiders,
//   });
// }

class AdminModel {
  int totalBuses;
  int totalRoutes;
  int totalDrivers;
  int allocatedRiders;

  AdminModel({
    this.totalBuses = 0,
    this.totalRoutes = 0,
    this.totalDrivers = 0,
    this.allocatedRiders = 0,
  });
}