
import 'package:bus_management/core/storage/preferences_service.dart';
import 'package:bus_management/modules/admin/view/admin_driver_view.dart';
import 'package:bus_management/modules/auth/controller/bus_controller.dart';
import 'package:bus_management/modules/auth/controller/driver_controller.dart';
import 'package:bus_management/modules/auth/controller/route_controller.dart';
import 'package:bus_management/modules/auth/controller/student_controller.dart';
import 'package:bus_management/modules/auth/view/allocation_view.dart';
import 'package:bus_management/modules/auth/view/bus_view.dart';
import 'package:bus_management/modules/auth/view/driver_view.dart';
import 'package:bus_management/modules/auth/view/fee_view.dart';
import 'package:bus_management/modules/auth/view/login_view.dart';
import 'package:bus_management/modules/auth/view/reports_view.dart';
import "package:bus_management/modules/auth/view/route_view.dart";
import 'package:bus_management/modules/auth/view/student_view.dart';
import 'package:bus_management/modules/auth/view/widgets/quick_action_card.dart';
import 'package:bus_management/modules/auth/view/widgets/stat_card.dart';
import 'package:bus_management/services/token_service.dart';


import 'package:flutter/material.dart';

class AdminView extends StatefulWidget {
  const AdminView({super.key});

  @override
  State<AdminView> createState() => _AdminViewState();
}

class _AdminViewState extends State<AdminView> {
  final RouteController routeController = RouteController();
  final BusController busController = BusController();
  final StudentController studentController = StudentController();
  final DriverController driverController = DriverController();

@override
void initState() {
  super.initState();

  loadDashboardData();
}

Future<void> loadDashboardData() async {
  await routeController.getRoutes();
  await busController.getBuses();
  await studentController.getStudents();
  await driverController.getDrivers();

  if (mounted) {
    setState(() {});
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F3F6),

      // ================= APP BAR =================

      appBar: AppBar(
        backgroundColor: const Color(0xFFF1F3F6),
        elevation: 0,

        leading: const Icon(
          Icons.menu,
          color: Color(0xFF172033),
        ),

        title: const Text(
          'Admin Console',
          style: TextStyle(
            color: Color(0xFF172033),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
  onPressed: () async {
  final preferencesService = PreferencesService();

   await TokenService.clearToken();

   await preferencesService.clearLoginData();

   final isLoggedIn = await preferencesService.getLoginState();
final role = await preferencesService.getRole();

print("AFTER LOGOUT LOGIN STATE: $isLoggedIn");
print("AFTER LOGOUT ROLE: $role");

  if (!context.mounted) return;

  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(
      builder: (context) => const LoginView(),
    ),
    (route) => false,
  );
},

            icon: const Icon(
              Icons.logout,
              color: Colors.red,
            ),
          ),
        ],
      ),

      // ================= BODY =================

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // ================= WELCOME CARD =================

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(28),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF1451A4),
                    Color(0xFF3975D0),
                  ],
                ),

                borderRadius:
                    BorderRadius.circular(28),

                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.20),
                    blurRadius: 15,
                    offset: const Offset(0, 7),
                  ),
                ],
              ),

              child: const Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    'Welcome Back, Admin!',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 12),

                  Text(
                    'Here is the status of college vehicles '
                    'and route operations today.',

                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            // ================= STAT CARDS =================

            Row(
              children: [

                Expanded(
                  child:StatCard(
  icon: Icons.alt_route,
  value: routeController.routes.length.toString(),
  title: 'Total Routes',
  colors: const [
    Color(0xFF1451A4),
    Color(0xFF3975D0),
  ],
),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: StatCard(
  icon: Icons.alt_route,
  value: busController.buses.length.toString(),
title: 'Total Buses',
  colors: const [
    Color(0xFF1451A4),
    Color(0xFF3975D0),
  ],
),
                ),
              ],
            ),

            const SizedBox(height: 18),

            Row(
              children: [

                Expanded(
                  child:StatCard(
  icon: Icons.alt_route,
  value: studentController.students.length.toString(),
title: 'Total Students',
  colors: const [
    Color(0xFF1451A4),
    Color(0xFF3975D0),
  ],
),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: StatCard(
  icon: Icons.alt_route,
  value: driverController.drivers.length.toString(),
title: 'Total Drivers',
  colors: const [
    Color(0xFF1451A4),
    Color(0xFF3975D0),
  ],
),
                ),
              ],
            ),

            const SizedBox(height: 35),

            // ================= QUICK ACTIONS =================

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius:
                    BorderRadius.circular(28),

                border: Border.all(
                  color: Colors.grey.shade300,
                ),
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const Text(
                    'Quick Actions',

                    style: TextStyle(
                      color: Color(0xFF172033),
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  GridView.count(
                    crossAxisCount: 3,

                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,

                    shrinkWrap: true,

                    physics:
                        const NeverScrollableScrollPhysics(),

                    childAspectRatio: 1.1,

                    children: [

                      // ================= BUSES =================

                    QuickActionCard(
                        title: 'Buses',
                        icon:
                            Icons.directions_bus,
                        iconColor:
                            const Color(0xFF1451A4),
                        backgroundColor:
                            const Color(0xFFE9EEF8),

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const BusView(),
                            ),
                          );
                        },
                      ),

                      // ================= ROUTES =================

                      QuickActionCard(
                        title: 'Routes',
                        icon: Icons.alt_route,
                        iconColor:
                            const Color(0xFF159BB5),
                        backgroundColor:
                            const Color(0xFFE8F5F7),

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  RouteView(
                                              controller: routeController,
                                              busController: busController,

                                  ),
                            ),
                          );
                          // Routes page
                        },
                      ),

                      // ================= DRIVERS =================

                  QuickActionCard(
                        title: 'Drivers',
                        icon:
                            Icons.account_circle,
                        iconColor:
                            const Color(0xFF8E219B),
                        backgroundColor:
                            const Color(0xFFF5E8F6),

                        onTap: () {
                          Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const DriverView(),
      ),
    );
                          // Drivers page
                        },
                      ),

                      // ================= STUDENTS =================

                      QuickActionCard(
                        title: 'Students',
                        icon: Icons.school,
                        iconColor:
                            const Color(0xFF303F9F),
                        backgroundColor:
                            const Color(0xFFE8EBF7),

                        onTap: () {
                          Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const StudentView(),
  ),
);
                          // Students page
                        },
                      ),

                      // ================= ALLOCATION =================

                      QuickActionCard(
                        title: 'Allocation',
                        icon:
                            Icons.swap_horiz,
                        iconColor:
                            const Color(0xFF168A78),
                        backgroundColor:
                            const Color(0xFFE6F3F0),

                       onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const AllocationView(),
    ),
  );
},
                      ),

                      // ================= FEES =================

                      QuickActionCard(
                        title: 'Fees',
                        icon: Icons.payments,
                        iconColor:
                            const Color(0xFF438C4A),
                        backgroundColor:
                            const Color(0xFFEAF5EB),

                        onTap: () {
                          Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => FeeView(
      studentController: StudentController(),
    ),
  ),
);
                          // Fees page
                        },
                      ),

                      // ================= REPORTS =================

                      QuickActionCard(
                        title: 'Reports',
                        icon:
                            Icons.analytics,
                        iconColor:
                            const Color(0xFFD47B00),
                        backgroundColor:
                            const Color(0xFFFFF3DE),

                        onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const ReportsView(),
    ),
  );
},
                      ),

                      // ================= DRIVER MODE =================

                      QuickActionCard(
                        title: 'Driver Mode',
                        icon:
                            Icons.directions_bus,
                        iconColor:
                            const Color(0xFF546570),
                        backgroundColor:
                            const Color(0xFFE9EDF0),

                        onTap: () {
                          Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) =>
         const AdminDriverView(),
  ),
);
                          // Driver mode
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}