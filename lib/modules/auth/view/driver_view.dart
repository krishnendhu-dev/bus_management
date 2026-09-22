import 'package:bus_management/modules/auth/view/edit_driver_view.dart';
import 'package:flutter/material.dart';
import 'package:bus_management/modules/auth/view/add_driver_view.dart';
import '../controller/driver_controller.dart';
import 'widgets/driver_card.dart';

class DriverView extends StatefulWidget {
  const DriverView({super.key});

  @override
  State<DriverView> createState() => _DriverViewState();
}

class _DriverViewState extends State<DriverView> {
  final DriverController controller = DriverController();

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadDrivers();

    controller.searchController.addListener(() {
      setState(() {
        controller.searchDriver(
          controller.searchController.text,
        );
      });
    });
  }

  Future<void> loadDrivers() async {
    setState(() {
      isLoading = true;
    });

    await controller.getDrivers();

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });

    debugPrint(
      "DRIVER VIEW COUNT: ${controller.filteredDrivers.length}",
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F3F6),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF1F3F6),
        elevation: 0,

        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back,
            size: 28,
            color: Color(0xFF172033),
          ),
        ),

        title: const Text(
          'Driver Management',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF172033),
          ),
        ),
      ),

      body: Column(
        children: [

          // SEARCH BAR
          Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              16,
              20,
              16,
            ),
            child: TextField(
              controller: controller.searchController,
              decoration: InputDecoration(
                hintText: 'Search driver...',
                prefixIcon: const Icon(
                  Icons.search,
                ),
                suffixIcon:
                    controller.searchController.text.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              controller.clearSearch();

                              setState(() {});
                            },
                            icon: const Icon(
                              Icons.close,
                            ),
                          )
                        : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // DRIVER LIST
          Expanded(
            child: isLoading
                ? const Center(
                    child:
                        CircularProgressIndicator(),
                  )
                : controller.filteredDrivers.isEmpty
                    ? const Center(
                        child: Text(
                          'No drivers found',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),

                        itemCount:
                            controller.filteredDrivers.length,

                        itemBuilder:
                            (context, index) {
                          final driver =
                              controller.filteredDrivers[index];

                          return DriverCard(
                            driver: driver,

                            onEdit: () async {
  final updated = await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => EditDriverView(
        driver: driver,
      ),
    ),
  );

  if (updated == true) {
    await loadDrivers();
  }
},
onDelete: () async {
  final success = await controller.deleteDriver(driver.id);

  if (!mounted) return;

  if (success) {
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Driver deleted successfully"),
      ),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Failed to delete driver"),
      ),
    );
  }
},
                          );
                        },
                      ),
          ),
        ],
      ),

      floatingActionButton:
          FloatingActionButton(
        backgroundColor:
            const Color(0xFF0D47A1),

        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  const AddDriverView(),
            ),
          );

          // IMPORTANT: GET DATA AGAIN
          await loadDrivers();
        },

        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 30,
        ),
      ),
    );
  }
}



