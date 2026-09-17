// import 'package:bus_management/modules/auth/controller/admin_controller.dart';
// import 'package:bus_management/modules/auth/model/admin_model.dart';
// import 'package:flutter/material.dart';



// import 'widgets/app_drawer.dart';
// import 'widgets/quick_action_card.dart';
// import 'widgets/stat_card.dart';

// class DashboardView extends StatelessWidget {
//   const DashboardView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final DashboardController controller = DashboardController();

//     final DashboardModel data = controller.getDashboardData();

//     return Scaffold(
//       drawer: const AppDrawer(),

//       // ---------------- APP BAR ----------------

//       appBar: AppBar(
//         backgroundColor: const Color(0xFFF1F3F6),
//         elevation: 0,

//         leading: Builder(
//           builder: (context) {
//             return IconButton(
//               icon: const Icon(
//                 Icons.menu,
//                 size: 32,
//                 color: Color(0xFF1E293B),
//               ),
//               onPressed: () {
//                 Scaffold.of(context).openDrawer();
//               },
//             );
//           },
//         ),

//         title: const Text(
//           'Admin Console',
//           style: TextStyle(
//             fontSize: 25,
//             fontWeight: FontWeight.bold,
//             color: Color(0xFF1E293B),
//           ),
//         ),

//         actions: [
//           IconButton(
//             onPressed: () {},
//             icon: const Icon(
//               Icons.logout,
//               size: 30,
//               color: Color(0xFFE53935),
//             ),
//           ),
//           const SizedBox(width: 8),
//         ],
//       ),

//       // ---------------- BODY ----------------

//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.fromLTRB(
//             20,
//             10,
//             20,
//             30,
//           ),

//           child: Column(
//             children: [

//               // ---------------- WELCOME CARD ----------------

//               Container(
//                 width: double.infinity,

//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 28,
//                   vertical: 32,
//                 ),

//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                     colors: [
//                       Color(0xFF2164C5),
//                       Color(0xFF3975D0),
//                     ],
//                   ),

//                   borderRadius: BorderRadius.circular(35),

//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.blue.withOpacity(0.18),
//                       blurRadius: 18,
//                       offset: const Offset(0, 8),
//                     ),
//                   ],
//                 ),

//                 child: const Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [

//                     Text(
//                       'Welcome Back, Admin!',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 27,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),

//                     SizedBox(height: 14),

//                     Text(
//                       'Here is the status of college vehicles and route\n'
//                       'operations today.',
//                       style: TextStyle(
//                         color: Colors.white70,
//                         fontSize: 17,
//                         height: 1.45,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 50),

//               // ---------------- STAT ROW 1 ----------------

//               Row(
//                 children: [

//                   Expanded(
//                     child: StatCard(
//                       title: 'Total Buses',
//                       value: data.totalBuses.toString(),
//                       icon: Icons.directions_bus,
//                       colors: const [
//                         Color(0xFF2264C4),
//                         Color(0xFF3977D1),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(width: 30),

//                   Expanded(
//                     child: StatCard(
//                       title: 'Total Routes',
//                       value: data.totalRoutes.toString(),
//                       icon: Icons.alt_route,
//                       colors: const [
//                         Color(0xFF2264C4),
//                         Color(0xFF3977D1),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 32),

//               // ---------------- STAT ROW 2 ----------------

//               Row(
//                 children: [

//                   Expanded(
//                     child: StatCard(
//                       title: 'Total Drivers',
//                       value: data.totalDrivers.toString(),
//                       icon: Icons.account_circle,
//                       colors: const [
//                         Color(0xFF8B00D4),
//                         Color(0xFFB000E8),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(width: 30),

//                   Expanded(
//                     child: StatCard(
//                       title: 'Allocated Riders',
//                       value: data.allocatedRiders.toString(),
//                       icon: Icons.people_outline,
//                       colors: const [
//                         Color(0xFF7951C9),
//                         Color(0xFF9163D8),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 65),

//               // ---------------- QUICK ACTIONS ----------------

//               Container(
//                 width: double.infinity,

//                 padding: const EdgeInsets.fromLTRB(
//                   30,
//                   40,
//                   30,
//                   35,
//                 ),

//                 decoration: BoxDecoration(
//                   color: const Color(0xFFF8F9FA),

//                   borderRadius: BorderRadius.circular(32),

//                   border: Border.all(
//                     color: Colors.grey.shade300,
//                     width: 1.5,
//                   ),

//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.05),
//                       blurRadius: 15,
//                       offset: const Offset(0, 5),
//                     ),
//                   ],
//                 ),

//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,

//                   children: [

//                     const Text(
//                       'Quick Actions',
//                       style: TextStyle(
//                         fontSize: 25,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFF172033),
//                       ),
//                     ),

//                     const SizedBox(height: 35),

//                     GridView.count(
//                       crossAxisCount: 3,
//                       crossAxisSpacing: 20,
//                       mainAxisSpacing: 25,

//                       shrinkWrap: true,

//                       physics:
//                           const NeverScrollableScrollPhysics(),

//                       childAspectRatio: 0.9,

//                       children: const [

//                         QuickActionCard(
//                           title: 'Buses',
//                           icon: Icons.directions_bus,
//                           iconColor: Color(0xFF1451A4),
//                           backgroundColor: Color(0xFFE9EEF8),
//                         ),

//                         QuickActionCard(
//                           title: 'Routes',
//                           icon: Icons.alt_route,
//                           iconColor: Color(0xFF0799C5),
//                           backgroundColor: Color(0xFFE5F3F6),
//                         ),

//                         QuickActionCard(
//                           title: 'Drivers',
//                           icon: Icons.account_circle,
//                           iconColor: Color(0xFF8B1BA4),
//                           backgroundColor: Color(0xFFF3E8F3),
//                         ),

//                         QuickActionCard(
//                           title: 'Students',
//                           icon: Icons.school,
//                           iconColor: Color(0xFF253E94),
//                           backgroundColor: Color(0xFFE9EDF8),
//                         ),

//                         QuickActionCard(
//                           title: 'Allocation',
//                           icon: Icons.swap_horiz,
//                           iconColor: Color(0xFF087B68),
//                           backgroundColor: Color(0xFFE4F1EE),
//                         ),

//                         QuickActionCard(
//                           title: 'Fees',
//                           icon: Icons.payments_outlined,
//                           iconColor: Color(0xFF429447),
//                           backgroundColor: Color(0xFFE9F2E8),
//                         ),

//                         QuickActionCard(
//                           title: 'Reports',
//                           icon: Icons.insert_chart_outlined,
//                           iconColor: Color(0xFFD47A00),
//                           backgroundColor: Color(0xFFF6EFE2),
//                         ),

//                         QuickActionCard(
//                           title: 'Driver Mode',
//                           icon: Icons.directions_bus_outlined,
//                           iconColor: Color(0xFF526272),
//                           backgroundColor: Color(0xFFE9EDF0),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }