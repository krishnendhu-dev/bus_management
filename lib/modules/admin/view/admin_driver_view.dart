import 'package:bus_management/modules/admin/view/driver_details_view.dart';
import 'package:bus_management/modules/auth/controller/driver_controller.dart';
import 'package:flutter/material.dart';


class AdminDriverView extends StatefulWidget {
  const AdminDriverView({super.key});

  @override
  State<AdminDriverView> createState() => _AdminDriverViewState();
}

class _AdminDriverViewState extends State<AdminDriverView> {
  final DriverController controller = DriverController();

  @override
  void initState() {
    super.initState();
    loadDrivers();
  }

  Future<void> loadDrivers() async {
    await controller.getDrivers();

    if (!mounted) return;

    setState(() {});
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Console'),
      ),
      body: Padding(
  padding: const EdgeInsets.all(20),
  child: Column(
    children: [
      TextField(
        controller: controller.searchController,
        onChanged: (value) {
          setState(() {
            controller.searchDriver(value);
          });
        },
        decoration: InputDecoration(
          hintText: 'Search driver...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      const SizedBox(height: 20),

      Expanded(
        child: ListView.builder(
          itemCount: controller.filteredDrivers.length,
          itemBuilder: (context, index) {
            final driver = controller.filteredDrivers[index];

            return Card(
              child: ListTile(
                 onTap: () {
                  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => AdminDriverDetailsView(driver: driver),
    ),
  );
      // Driver details will be added next
    },
                leading: const CircleAvatar(
                  child: Icon(Icons.person),
                ),
                title: Text(driver.name),
                subtitle: Text(driver.licenseNumber),
                trailing: const Icon(Icons.arrow_forward_ios),
              ),
            );
          },
        ),
      ),
    ],
  ),
),
    );
  }
}