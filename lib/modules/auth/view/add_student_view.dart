import 'package:bus_management/modules/auth/controller/add_student_controller.dart';
import 'package:bus_management/modules/auth/controller/route_controller.dart';
import 'package:bus_management/modules/auth/model/student_model.dart';
import 'package:bus_management/services/api_service.dart';
import 'package:flutter/material.dart';

class AddStudentView extends StatefulWidget {
  const AddStudentView({
    super.key,
  });

  @override
  State<AddStudentView> createState() => _AddStudentViewState();
}

class _AddStudentViewState extends State<AddStudentView> {
  final AddStudentController controller = AddStudentController();

  final RouteController routeController = RouteController();

  final Color primaryColor = const Color(0xff1250A4);

  @override
  void initState() {
    super.initState();

    routeController.getRoutes().then((_) {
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

  Future<void> registerStudent() async {
    if (!controller.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all required fields"),
        ),
      );
      return;
    }

    final Student student = controller.createStudent();

    final success = await ApiService().registerStudent(student);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Student registered successfully"),
        ),
      );

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Student registration failed"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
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
          "Add Student",
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              _textField(
                controller: controller.nameController,
                icon: Icons.person_outline,
                label: "Student Name",
              ),

              _textField(
                controller: controller.admissionController,
                icon: Icons.badge_outlined,
                label: "Admission Number",
              ),

              _textField(
                controller: controller.departmentController,
                icon: Icons.school_outlined,
                label: "Department",
              ),

              _textField(
                controller: controller.emailController,
                icon: Icons.email_outlined,
                label: "Email Address",
                keyboardType: TextInputType.emailAddress,
              ),

              _textField(
                controller: controller.phoneController,
                icon: Icons.phone_outlined,
                label: "Phone Number",
                keyboardType: TextInputType.phone,
              ),

              _textField(
                controller: controller.passwordController,
                icon: Icons.lock_outline,
                label: "Password",
                obscureText: true,
              ),

              const SizedBox(height: 12),

              const Text(
                "Fee Details",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _textField(
                      controller: controller.totalAmountController,
                      icon: Icons.payments_outlined,
                      label: "Total Amount",
                      keyboardType: TextInputType.number,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _textField(
                      controller: controller.paidAmountController,
                      icon: Icons.account_balance_wallet_outlined,
                      label: "Paid Amount",
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              const Text(
                "Transit Allocation",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              _routeDropdown(),

              const SizedBox(height: 30),

              _stopDropdown(),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,

                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    child: const Text(
                      "Cancel",
                      style: TextStyle(
                        fontSize: 17,
                        color: Colors.grey,
                      ),
                    ),
                  ),

                  const SizedBox(width: 15),

                  ElevatedButton(
                    onPressed: registerStudent,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,

                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 16,
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    child: const Text(
                      "Register",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // TEXT FIELD
  // --------------------------------------------------

  Widget _textField({
    required TextEditingController controller,
    required IconData icon,
    required String label,
    bool obscureText = false,
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,

        decoration: InputDecoration(
          prefixIcon: Icon(
            icon,
            color: const Color(0xff3474C5),
            size: 28,
          ),

          labelText: label,

          labelStyle: const TextStyle(
            fontSize: 17,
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
      ),
    );
  }

  // --------------------------------------------------
  // ROUTE DROPDOWN
  // --------------------------------------------------

  Widget _routeDropdown() {
    return DropdownButtonFormField<String>(
      value: controller.selectedRouteId,

      decoration: InputDecoration(
        labelText: "Select Route",

        prefixIcon: const Icon(
          Icons.alt_route,
          size: 30,
        ),

        filled: true,

        fillColor: Colors.white,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),

      items: routeController.routes
          .where(
            (route) =>
                route.id != null && route.id!.isNotEmpty,
          )
          .map((route) {
            return DropdownMenuItem<String>(
              value: route.id,
              child: Text(route.routeName),
            );
          })
          .toList(),

      onChanged: (value) {
        final route = routeController.routes.firstWhere(
          (route) => route.id == value,
        );

        setState(() {
          controller.selectedRouteId = route.id;
          controller.selectedRoute = route.routeName;
          controller.selectedBusId = route.busId;
        });
      },
    );
  }

    Widget _stopDropdown() {
  final selectedRoute = routeController.routes.firstWhere(
    (route) => route.id == controller.selectedRouteId,
    orElse: () => routeController.routes.first,
  );

  return DropdownButtonFormField<String>(
    value: controller.selectedStopId,

    decoration: InputDecoration(
      labelText: "Select Stop",
      prefixIcon: const Icon(
        Icons.location_on_outlined,
        size: 30,
      ),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),

    items: selectedRoute.stops
        .where((stop) => stop.stopId.isNotEmpty)
        .map((stop) {
      return DropdownMenuItem<String>(
        value: stop.stopId,
        child: Text(stop.stopName),
      );
    }).toList(),

    onChanged: (value) {
      setState(() {
        controller.selectedStopId = value;
      });
    },
  );
}
  }
