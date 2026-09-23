import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'package:bus_management/modules/auth/model/tracking_model.dart';
import 'package:bus_management/services/api_service.dart';

class StudentTrackingView extends StatefulWidget {
  const StudentTrackingView({super.key});

  @override
  State<StudentTrackingView> createState() => _StudentTrackingViewState();
}

class _StudentTrackingViewState extends State<StudentTrackingView> {
  final ApiService apiService = ApiService();

  TrackingModel? tracking;
  bool isLoading = true;
  Timer? trackingTimer;

 @override
void initState() {
  super.initState();

  loadTracking();

  trackingTimer = Timer.periodic(
    const Duration(seconds: 20),
    (_) {
      loadTracking(showLoading: false);
    },
  );
}

  Future<void> loadTracking({bool showLoading = true}) async {
  if (showLoading) {
    setState(() {
      isLoading = true;
    });
  }

    try {
      final result = await apiService.getMyBusTracking();

      if (!mounted) return;

      setState(() {
        tracking = result;
        isLoading = false;
      });
    } catch (e) {
      debugPrint("STUDENT TRACKING ERROR: $e");

      if (!mounted) return;

      setState(() {
        tracking = null;
        isLoading = false;
      });
    }
  }

  @override
void dispose() {
  trackingTimer?.cancel();
  super.dispose();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: const Text(
          "Track My Bus",
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: const Color(0xff1250A4),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: loadTracking,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : tracking == null
              ? _buildNoTracking()
              : _buildTrackingScreen(),
    );
  }

  Widget _buildNoTracking() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.location_off_outlined,
            size: 60,
            color: Colors.grey,
          ),
          SizedBox(height: 16),
          Text(
            "Bus tracking information\nnot available",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingScreen() {
    final bus = tracking!;

    final position = LatLng(
      bus.busLatitude,
      bus.busLongitude,
    );

    return Column(
      children: [
        Expanded(
          child: FlutterMap(
            options: MapOptions(
              initialCenter: position,
              initialZoom: 14,
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.bus_management',
              ),

              MarkerLayer(
                markers: [
                  Marker(
                    point: position,
                    width: 65,
                    height: 65,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.20),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.directions_bus,
                        size: 38,
                        color: Color(0xff1250A4),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        _buildBusInformation(bus),
      ],
    );
  }

  Widget _buildBusInformation(TrackingModel bus) {
    final bool isLive = bus.isLive;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(26),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  bus.busName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff172033),
                  ),
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isLive
                      ? Colors.green.withOpacity(0.10)
                      : Colors.orange.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 9,
                      color: isLive
                          ? Colors.green
                          : Colors.orange,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isLive ? "LIVE" : "OUTDATED",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: isLive
                            ? Colors.green
                            : Colors.orange,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 4),

          Text(
            bus.busNumber,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 18),

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xffF5F7FA),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xff1250A4)
                        .withOpacity(0.10),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.location_on_outlined,
                    color: Color(0xff1250A4),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Current Stop",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        bus.currentStopName.isEmpty
                            ? "Not available"
                            : bus.currentStopName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff172033),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              const Icon(
                Icons.directions_outlined,
                size: 20,
                color: Color(0xff667085),
              ),
              const SizedBox(width: 8),
              Text(
                bus.tripStatus,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xff667085),
                ),
              ),
            ],
          ),

          if (bus.statusMessage.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              bus.statusMessage,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ],
      ),
    );
  }
}