import 'package:flutter/material.dart';
import '../../model/driver_model.dart';

class DriverCard extends StatelessWidget {
  final DriverModel driver;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const DriverCard({
    super.key,
    required this.driver,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8ECEF),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // PROFILE ICON
          const CircleAvatar(
            radius: 30,
            backgroundColor: Color(0xFFC4CBD4),
            child: Icon(
              Icons.person,
              size: 38,
              color: Color(0xFF1451A4),
            ),
          ),

          const SizedBox(width: 12),

          // DRIVER DETAILS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  driver.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF172033),
                  ),
                ),

                const SizedBox(height: 8),

                _buildInfoRow(
                  icon: Icons.phone_outlined,
                  text: driver.phone,
                ),

                const SizedBox(height: 6),

                _buildInfoRow(
                  icon: Icons.email_outlined,
                  text: driver.email,
                ),

                const SizedBox(height: 6),

                _buildInfoRow(
                  icon: Icons.badge_outlined,
                  text: "Lic: ${driver.licenseNumber}",
                ),
              ],
            ),
          ),

          // EDIT BUTTON
          IconButton(
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(8),
            onPressed: onEdit,
            icon: const Icon(
              Icons.edit,
              color: Color(0xFF1451A4),
              size: 25,
            ),
          ),

          // DELETE BUTTON
          IconButton(
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(8),
            onPressed: onDelete,
            icon: const Icon(
              Icons.delete_outline,
              color: Colors.redAccent,
              size: 25,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String text,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: const Color(0xFF667085),
        ),

        const SizedBox(width: 6),

        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF667085),
            ),
          ),
        ),
      ],
    );
  }
}



// import 'package:flutter/material.dart';
// import '../../model/driver_model.dart';

// class DriverCard extends StatelessWidget {
//   final DriverModel driver;
//   final VoidCallback onDelete;
//   final VoidCallback onEdit;

//   const DriverCard({
//     super.key,
//     required this.driver,
//     required this.onDelete,
//     required this.onEdit,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 20),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: const Color(0xFFE8ECEF),
//         borderRadius: BorderRadius.circular(25),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           const CircleAvatar(
//             radius: 35,
//             backgroundColor: Color(0xFFC4CBD4),
//             child: Icon(
//               Icons.person,
//               size: 45,
//               color: Color(0xFF1451A4),
//             ),
//           ),
//           const SizedBox(width: 20),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   driver.name,
//                   style: const TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF172033),
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Row(
//                   children: [
//                     const Icon(Icons.phone_outlined, size: 20, color: Color(0xFF667085)),
//                     const SizedBox(width: 8),
//                     Text(driver.phone, style: const TextStyle(fontSize: 16, color: Color(0xFF667085))),
//                   ],
//                 ),
//                 const SizedBox(height: 6),
            
//                   Row(
//                     children: [
//                       const Icon(Icons.email_outlined, size: 20, color: Color(0xFF667085)),
//                       const SizedBox(width: 8),
//                       Text(driver.email, style: const TextStyle(fontSize: 16, color: Color(0xFF667085))),
//                     ],
//                   ),
               
//                 const SizedBox(height: 6),
//                 Row(
//                   children: [
//                     const Icon(Icons.badge_outlined, size: 20, color: Color(0xFF667085)),
//                     const SizedBox(width: 8),
//                     Text('Lic: ${driver.licenseNumber}', style: const TextStyle(fontSize: 16, color: Color(0xFF667085))),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           IconButton(
//             onPressed: onEdit,
//             icon: const Icon(
//               Icons.edit,
//               color: Color(0xFF1451A4),
//               size: 30,
//             ),
//           ),
//           IconButton(
//             onPressed: onDelete,
//             icon: const Icon(
//               Icons.delete_outline,
//               color: Colors.redAccent,
//               size: 30,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }