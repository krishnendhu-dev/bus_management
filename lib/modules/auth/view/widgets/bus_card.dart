import 'package:flutter/material.dart';
import '../../model/bus_model.dart';

class BusCard extends StatelessWidget {
  final BusModel bus;

  const BusCard({
    super.key,
    required this.bus,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Column(
        children: [
          // =========================
          // BUS NAME + BUS NUMBER
          // =========================
          Row(
            children: [
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8EEF7),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.directions_bus,
                  size: 45,
                  color: Color(0xFF1451A4),
                ),
              ),

              const SizedBox(width: 22),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bus.busName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      bus.busNumber,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          Divider(
            color: Colors.grey.shade300,
          ),

          const SizedBox(height: 20),

          // =========================
          // DRIVER
          // =========================
          Row(
            children: [
              Icon(
                Icons.account_circle,
                color: Colors.grey.shade600,
              ),

              const SizedBox(width: 10),

              const Text(
                'Driver ID:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: Text(
                  bus.driverId ?? 'Not assigned',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 17,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          // =========================
          // CAPACITY
          // =========================
          Row(
            children: [
              Icon(
                Icons.event_seat,
                color: Colors.grey.shade600,
              ),

              const SizedBox(width: 10),

              Text(
                'Capacity: ${bus.capacity} seats',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}