import 'package:bus_management/modules/auth/model/driver_model.dart';
import 'package:flutter/material.dart';

import '../controller/add_bus_controller.dart';

class AddBusView extends StatefulWidget {
const AddBusView({super.key});

@override
State<AddBusView> createState() => _AddBusViewState();
}

class _AddBusViewState extends State<AddBusView> {
final AddBusController controller =
AddBusController();

@override
void initState() {
  super.initState();

  controller.loadDrivers().then((_) {
    if (mounted) {
      setState(() {});
    }
  });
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
      'Add New Bus',

      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Color(0xFF172033),
      ),
    ),
  ),

  body: SafeArea(
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        48,
        45,
        48,
        40,
      ),

      child: Form(
        key: controller.formKey,

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            // ================= TITLE =================

            const Text(
              'Register a New Bus',

              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172033),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Provide valid registration details, seat capacities, '
              'driver, and routing assignment.',

              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF667085),
                height: 1.5,
              ),
            ),

            const SizedBox(height: 45),

            // ================= LICENSE =================

            _buildTextField(
              controller:
                  controller.licenseController,

              icon: Icons.badge_outlined,

              label: 'Bus License Number',

              validator: (value) {
                if (value == null ||
                    value.trim().isEmpty) {
                  return 'Enter bus license number';
                }

                return null;
              },
            ),

            const SizedBox(height: 28),

            // ================= NAME =================

            _buildTextField(
              controller:
                  controller.nameController,

              icon: Icons.directions_bus,

              label: 'Bus Label / Name',

              validator: (value) {
                if (value == null ||
                    value.trim().isEmpty) {
                  return 'Enter bus name';
                }

                return null;
              },
            ),

            const SizedBox(height: 28),

            // ================= CAPACITY =================

            _buildTextField(
              controller:
                  controller.capacityController,

              icon: Icons.event_seat,

              label: 'Seat Capacity',

              keyboardType:
                  TextInputType.number,

              validator: (value) {
                if (value == null ||
                    value.trim().isEmpty) {
                  return 'Enter seat capacity';
                }

                if (int.tryParse(value) == null) {
                  return 'Enter a valid number';
                }

                return null;
              },
            ),

            const SizedBox(height: 28),

            // ================= DRIVER =================

            DropdownButtonFormField<DriverModel>(
              value: controller.selectedDriver,
               isExpanded: true,

              decoration: InputDecoration(
                prefixIcon: const Icon(
                  Icons.account_circle,
                  color: Color(0xFF3975D0),
                  size: 38,
                ),
                

                labelText: 'Assigned Driver',

                labelStyle: const TextStyle(
  fontSize: 18,
  color: Color(0xFF172033),
),


                filled: true,

                fillColor: Colors.white,

                contentPadding:
                    const EdgeInsets.symmetric(
                  vertical: 22,
                  horizontal: 20,
                ),

                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(22),

                  borderSide: BorderSide(
                    color: Colors.grey.shade300,
                  ),
                ),

                enabledBorder:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(22),

                  borderSide: BorderSide(
                    color: Colors.grey.shade300,
                  ),
                ),

                focusedBorder: OutlineInputBorder(
  borderRadius: BorderRadius.circular(22),
  borderSide: const BorderSide(
    color: Color(0xFF3975D0),
    width: 2,
  ),
),
              ),

              hint: const Text(
                'Unassigned / Standby',
                style: TextStyle(
                  fontSize: 17,
                  color: Color(0xFF667085),
                ),
              ),

              items: controller.drivers.map((driver) {
    return DropdownMenuItem<DriverModel>(
      value: driver,

      // 👇 Driver name display cheyyum
      child: Text(driver.name),
    );
  }).toList(),

  onChanged: (value) {
    setState(() {
      controller.selectDriver(value);
    });
  },
),

            const SizedBox(height: 55),

            // ================= REGISTER =================

            SizedBox(
              width: double.infinity,
              height: 90,

              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient:
                      const LinearGradient(
                    colors: [
                      Color(0xFF2164C5),
                      Color(0xFF3975D0),
                    ],
                  ),

                  borderRadius:
                      BorderRadius.circular(22),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue
                          .withOpacity(0.20),

                      blurRadius: 15,

                      offset:
                          const Offset(0, 7),
                    ),
                  ],
                ),

                child: ElevatedButton(
                 onPressed: () async {
  final success = await controller.registerBus();

  if (success && context.mounted) {
    Navigator.pop(context);
  }
},

                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.transparent,

                    shadowColor:
                        Colors.transparent,

                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(22),
                    ),
                  ),

                  child: const Text(
                    'Register Vehicle',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  ),
);

}

Widget _buildTextField({
required TextEditingController controller,
required IconData icon,
required String label,
TextInputType? keyboardType,
String? Function(String?)? validator,
}) {
return TextFormField(
controller: controller,

  keyboardType: keyboardType,

  validator: validator,

  style: const TextStyle(
    fontSize: 19,
    color: Color(0xFF172033),
  ),

  decoration: InputDecoration(
    prefixIcon: Icon(
      icon,
      color: const Color(0xFF3975D0),
      size: 38,
    ),

    labelText: label,

    labelStyle: const TextStyle(
      fontSize: 18,
      color: Color(0xFF172033),
    ),

    filled: true,

    fillColor: Colors.white,

    contentPadding:
        const EdgeInsets.symmetric(
      vertical: 22,
      horizontal: 20,
    ),

    border: OutlineInputBorder(
      borderRadius:
          BorderRadius.circular(22),

      borderSide: BorderSide(
        color: Colors.grey.shade300,
      ),
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius:
          BorderRadius.circular(22),

      borderSide: BorderSide(
        color: Colors.grey.shade300,
      ),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius:
          BorderRadius.circular(22),

      borderSide: const BorderSide(
        color: Color(0xFF3975D0),
        width: 2,
      ),
    ),

    errorBorder: OutlineInputBorder(
      borderRadius:
          BorderRadius.circular(22),

      borderSide: const BorderSide(
        color: Colors.red,
      ),
    ),
  ),
);

}
}