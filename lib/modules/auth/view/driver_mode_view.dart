import 'dart:async';

import 'package:bus_management/modules/auth/controller/driver_mode_controller.dart';
import 'package:bus_management/modules/auth/view/login_view.dart';

import 'package:flutter/material.dart';

class DriverModeView extends StatefulWidget {
   DriverModeView({
    super.key,
  });

  @override
  State<DriverModeView> createState() => _DriverModeViewState();
}

class _DriverModeViewState extends State<DriverModeView> {
  final DriverModeController controller = DriverModeController();

  final Color primaryColor = const Color(0xff1250A4);

  bool isLoading = true;
  Timer? _uiTimer;

 @override
void initState() {
  super.initState();
  print("🔥 DRIVER MODE VIEW OPENED");

  WidgetsBinding.instance.addPostFrameCallback((_) {
    loadDriverData();
  });
}

 Future<void> loadDriverData() async {
  print("🔥 LOADING DRIVER DATA IN VIEW...");

  setState(() {
    isLoading = true;
  });

  try {
    await controller.loadDriverData();
  } catch (e) {
    print("❌ VIEW ERROR WHILE LOADING: $e");
  } finally {
    if (mounted) {
      setState(() {
        isLoading = false;
      });
      print("🔥 UI REBUILT. isLoading set to FALSE");
    }
  }
}

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // --------------------------------------------------
  // START / STOP TRIP
  // --------------------------------------------------

Future<void> toggleTrip() async {
  if (controller.isTripActive) {
    controller.stopTrip();

    _uiTimer?.cancel();
    _uiTimer = null;

    setState(() {});

    return;
  }

  if (controller.selectedBus == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Please select a bus first",
        ),
      ),
    );

    return;
  }

  final success = await controller.startTrip();

  if (!mounted) return;

  if (success) {
    setState(() {});

    _uiTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        if (mounted) {
          setState(() {});
        }
      },
    );
  }
}

  // --------------------------------------------------
  // BUS DROPDOWN
  // --------------------------------------------------

  Widget buildBusDropdown() {
  return DropdownButtonFormField<String>(
    value: controller.selectedBus,
    decoration: InputDecoration(
      labelText: "Select Assigned Bus",
      hintText: "Choose a bus",
      prefixIcon: Icon(
        Icons.directions_bus,
        color: primaryColor,
        size: 32,
      ),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: Color(0xffD5D9E0),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: Color(0xffD5D9E0),
        ),
      ),
    ),
    items: controller.availableBuses
        .map(
          (bus) => DropdownMenuItem<String>(
            value: bus,
            child: Text(
              bus,
              style: const TextStyle(
                fontSize: 18,
              ),
            ),
          ),
        )
        .toList(),
    onChanged: isLoading
        ? null
        : (value) {
            if (value == null) return;

            setState(() {
              controller.selectBus(value);
            });
          },
  );
}

  // --------------------------------------------------
  // DRIVER SIMULATOR CARD
  // --------------------------------------------------

  Widget buildSimulatorCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: const Color(0xffD5D9E0),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.local_shipping_outlined,
            size: 65,
            color: primaryColor,
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Driver Mode Simulator",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Simulates hardware vehicle trackers by "
                  "sending GPS updates every 20 seconds.",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // SELECT BUS CARD
  // --------------------------------------------------

  Widget buildBusCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: const Color(0xffD5D9E0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Select Assigned Bus",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          isLoading
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(15),
                    child: CircularProgressIndicator(),
                  ),
                )
              : controller.availableBuses.isEmpty
                  ? const Text(
                      "No bus assigned",
                      style: TextStyle(
                        fontSize: 17,
                        color: Color(0xff64748B),
                      ),
                    )
                  : buildBusDropdown(),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // TRIP STATUS CARD
  // --------------------------------------------------

  Widget buildTripCard() {
    final active = controller.isTripActive;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: const Color(0xffD5D9E0),
        ),
      ),
      child: Column(
        children: [
          Icon(
            active ? Icons.wifi : Icons.wifi_off,
            size: 90,
            color: active
                ? Colors.green
                : const Color(0xff596579),
          ),
          const SizedBox(height: 20),
          Text(
            active ? "Trip Active" : "Trip Suspended",
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            active
                ? "Broadcasting vehicle coordinates."
                : "Configure vehicle selection and start trip "
                  "to broadcast coordinates.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 17,
              color: Colors.grey.shade600,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 25),
          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton.icon(
              onPressed: toggleTrip,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    active ? Colors.red : primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              icon: Icon(
                active ? Icons.stop : Icons.play_arrow,
                size: 27,
              ),
              label: Text(
                active ? "Stop Trip" : "Start Trip",
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // TELEMETRY DASHBOARD
  // --------------------------------------------------

  Widget buildTelemetryCard() {
    final active = controller.isTripActive;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: const Color(0xffD5D9E0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
  alignment: WrapAlignment.spaceBetween,
  crossAxisAlignment: WrapCrossAlignment.center,
  spacing: 10,
  runSpacing: 10,
  children: [
    const Text(
      "Live Telemetry Dashboard",
      style: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.bold,
      ),
    ),
    Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: active
            ? Colors.green.withOpacity(0.12)
            : Colors.grey.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: active
                  ? Colors.green
                  : const Color(0xff596579),
            ),
          ),
          const SizedBox(width: 7),
          Text(
            active ? "ONLINE" : "OFFLINE",
            style: TextStyle(
              color: active
                  ? Colors.green
                  : const Color(0xff596579),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ),
  ],
),
          const SizedBox(height: 18),
          const Divider(),
          const SizedBox(height: 12),
          _telemetryRow(
            icon: Icons.location_on_outlined,
            title: "Last Lat/Lng",
            value: active
                ? "${controller.latitudeText}, "
                  "${controller.longitudeText}"
                : "N/A",
          ),
          const SizedBox(height: 18),
          _telemetryRow(
            icon: Icons.access_time,
            title: "Last Broadcast Time",
            value: controller.lastBroadcastText,
          ),
          const SizedBox(height: 18),
          _telemetryRow(
            icon: Icons.timer_outlined,
            title: "Broadcast Frequency",
            value: "Every 20 seconds",
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // TELEMETRY ROW
  // --------------------------------------------------

  Widget _telemetryRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        const SizedBox(width: 0),
        Icon(
          icon,
          color: const Color(0xff64748B),
          size: 28,
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xff64748B),
            ),
          ),
        ),
        const SizedBox(width: 10),
       Flexible(
        child: Text(
          value,
          textAlign: TextAlign.end,
          softWrap: true,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
       ),
      ],
    );
  }

  // --------------------------------------------------
  // MAIN BUILD
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {
    print("🔥🔥 DRIVER MODE BUILD CALLED");

    return Scaffold(
      backgroundColor: const Color(0xffF7F8FB),
      appBar: AppBar(
        backgroundColor: const Color(0xffF7F8FB),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Driver Trip Console",
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              loadDriverData();
            },
            icon: const Icon(
              Icons.refresh,
              color: Colors.black,
              size: 30,
            ),
           tooltip: "Refresh",
    ),

    // LOGOUT
    IconButton(
      onPressed: () {
  print("🔥 LOGOUT CLICKED");

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const LoginView(),
    ),
  );
},
      icon: const Icon(
        Icons.logout,
        color: Colors.black,
        size: 30,
      ),
      tooltip: "Logout",
    ),
  ],
        
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              buildSimulatorCard(),
              const SizedBox(height: 30),
              buildBusCard(),
              const SizedBox(height: 30),
              buildTripCard(),
              const SizedBox(height: 30),
              buildTelemetryCard(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}