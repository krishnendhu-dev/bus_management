import 'package:bus_management/modules/auth/model/driver_model.dart';
import 'package:flutter/material.dart';


class AdminDriverDetailsView extends StatelessWidget {
  final DriverModel driver;

  const AdminDriverDetailsView({
    super.key,
    required this.driver,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              driver.name,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            _section(
              'Driver Information',
              [
                _item(Icons.phone, 'Phone', driver.phone),
                _item(Icons.email, 'Email', driver.email),
                _item(Icons.badge, 'License Number', driver.licenseNumber),
              ],
            ),

            const SizedBox(height: 16),

            _section(
              'Assigned Bus',
              [
                _item(Icons.directions_bus, 'Bus Name', driver.assignedBusName),
                _item(Icons.confirmation_number, 'Bus Number',
                    driver.assignedBusNumber),
              ],
            ),

            const SizedBox(height: 16),

            _section(
              'Assigned Route',
              [
                _item(Icons.route, 'Route', driver.assignedRouteName),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _item(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 3),
                Text(value.isEmpty ? 'Not assigned' : value),
              ],
            ),
          ),
        ],
      ),
    );
  }
}