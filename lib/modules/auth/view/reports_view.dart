import 'package:flutter/material.dart';

class ReportsView extends StatefulWidget {
  const ReportsView({super.key});

  @override
  State<ReportsView> createState() => _ReportsViewState();
}

class _ReportsViewState extends State<ReportsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports'),
      ),
     body: Padding(
  padding: const EdgeInsets.all(20),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Reports Overview',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 8),

      const Text(
        'View summary of the transport management system.',
        style: TextStyle(
          color: Colors.grey,
        ),
      ),

      const SizedBox(height: 24),

      Expanded(
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.4,
          children: [
            _reportCard(
              Icons.school,
              'Students',
              'View student report',
            ),

            _reportCard(
              Icons.directions_bus,
              'Buses',
              'View bus report',
            ),

            _reportCard(
              Icons.account_circle,
              'Drivers',
              'View driver report',
            ),

            _reportCard(
              Icons.alt_route,
              'Routes',
              'View route report',
            ),

            _reportCard(
              Icons.payments,
              'Fees',
              'View fee report',
            ),

            _reportCard(
              Icons.swap_horiz,
              'Allocation',
              'View allocation report',
            ),
          ],
        ),
      ),
    ],
  ),
),
    );
  }

  Widget _reportCard(
  IconData icon,
  String title,
  String subtitle,
) {
  return Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 32,
          ),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    ),
  );
}
}