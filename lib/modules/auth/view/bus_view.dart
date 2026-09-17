import 'package:bus_management/modules/auth/view/add_bus_view.dart';
import 'package:flutter/material.dart';

import 'package:bus_management/modules/auth/controller/bus_controller.dart';
import 'package:bus_management/modules/auth/view/widgets/bus_card.dart';

class BusView extends StatefulWidget {
  const BusView({super.key});

  @override
  State<BusView> createState() => _BusViewState();
}

class _BusViewState extends State<BusView> {
  final BusController controller = BusController();

  @override
  void initState() {
    super.initState();

    loadBuses();
    

    controller.searchController.addListener(() {
      if (!mounted) return;

      setState(() {
        controller.searchBus(
          controller.searchController.text,
        );
      });
    });
  }

  // ==============================
  // LOAD BUSES FROM API
  // ==============================

  Future<void> loadBuses() async {
    await controller.getBuses();

    if (!mounted) return;

    setState(() {});
  }

  // ==============================
  // DISPOSE
  // ==============================

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // ==============================
  // BUILD
  // ==============================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F3F6),

      // ==============================
      // APP BAR
      // ==============================

      appBar: AppBar(
        backgroundColor: const Color(0xFFF1F3F6),
        elevation: 0,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(
            Icons.arrow_back,
            size: 32,
            color: Color(0xFF172033),
          ),
        ),

        title: const Text(
          'Bus Fleet Management',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF172033),
          ),
        ),

        actions: [
          IconButton(
            onPressed: loadBuses,

            icon: const Icon(
              Icons.refresh,
              size: 32,
              color: Color(0xFF172033),
            ),
          ),
        ],
      ),

      // ==============================
      // BODY
      // ==============================

      body: Column(
        children: [

          // ==============================
          // SEARCH BAR
          // ==============================

          Padding(
            padding: const EdgeInsets.fromLTRB(
              32,
              20,
              32,
              25,
            ),

            child: Container(
              height: 80,

              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),

                border: Border.all(
                  color: Colors.grey.shade300,
                ),
              ),

              child: Row(
                children: [

                  const Icon(
                    Icons.search,
                    size: 32,
                    color: Color(0xFF1451A4),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: TextField(
                      controller:
                          controller.searchController,

                      decoration: const InputDecoration(
                        hintText:
                            'Search by bus number or name...',
                        border: InputBorder.none,

                        hintStyle: TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),

                  // Show close button only when typing
                  if (controller
                      .searchController
                      .text
                      .isNotEmpty)
                    IconButton(
                      onPressed: () {
                        controller.clearSearch();

                        setState(() {});
                      },

                      icon: const Icon(
                        Icons.close,
                        size: 28,
                      ),
                    ),
                ],
              ),
            ),
          ),

          // ==============================
          // BUS LIST
          // ==============================

          Expanded(
            child: controller.filteredBuses.isEmpty
                ? const Center(
                    child: Text(
                      'No buses found.',
                      style: TextStyle(
                        fontSize: 17,
                        color: Colors.grey,
                      ),
                    ),
                  )

                : ListView.builder(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 32,
                    ),

                    itemCount:
                        controller.filteredBuses.length,

                    itemBuilder:
                        (context, index) {
                      final bus =
                          controller
                              .filteredBuses[index];

                      return BusCard(
                        bus: bus,
                       
                      );
                    },
                  ),
          ),
        ],
      ),

      // ==============================
      // ADD BUS BUTTON
      // ==============================

      floatingActionButton:
          FloatingActionButton(
        backgroundColor:
            const Color(0xFF1451A4),

        onPressed: () async {
          // Open Add Bus page
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  const AddBusView(),
            ),
          );

          // After returning,
          // get latest buses from API
          await loadBuses();
        },

        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 35,
        ),
      ),
    );
  }
}