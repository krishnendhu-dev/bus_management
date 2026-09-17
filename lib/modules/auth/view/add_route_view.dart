import 'package:bus_management/modules/auth/controller/bus_controller.dart';
import 'package:bus_management/modules/auth/controller/route_controller.dart';
import 'package:bus_management/modules/auth/model/route_model.dart';
import 'package:flutter/material.dart';



class AddRouteView extends StatefulWidget {
  final RouteController controller;
    final BusController busController;


  const AddRouteView({
    super.key,
    required this.controller,
    required this.busController,
  });

  @override
  State<AddRouteView> createState() =>
      _AddRouteViewState();
}

class _AddRouteViewState
    extends State<AddRouteView> {

  final routeNameController =
      TextEditingController();

  final originController =
      TextEditingController();

  final destinationController =
      TextEditingController();

  final timeController =
      TextEditingController();

  final stopController =
      TextEditingController();

  String? selectedBus;

final List<StopModel> stops = [];

@override
void initState() {
super.initState();

widget.busController.getBuses().then((_) {
  if (mounted) {
    setState(() {});
  }
});
}
  @override
  void dispose() {
    routeNameController.dispose();
    originController.dispose();
    destinationController.dispose();
    timeController.dispose();
    stopController.dispose();

    super.dispose();
  }

  // ===================================================
  // ADD STOP
  // ===================================================

  void addStop() {
    final stopName = stopController.text.trim();

    if (stopName.isEmpty) {
    return;
  }

    setState(() {
      stops.add(StopModel(
        stopId: "",
        stopName: stopName,
        latitude: 0,
        longitude: 0,
      ));
      stopController.clear();
    });
  }

  // ===================================================
  // CREATE ROUTE
  // ===================================================

  Future<void> createRoute() async {
  // ===============================
  // VALIDATION
  // ===============================
  if (routeNameController.text.trim().isEmpty ||
      originController.text.trim().isEmpty ||
      destinationController.text.trim().isEmpty ||
      timeController.text.trim().isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please fill all required fields.'),
      ),
    );
    return;
  }

  if (stops.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please add at least one stop.'),
      ),
    );
    return;
  }


    final route = RouteModel(
    routeName: routeNameController.text.trim(),
    timing: timeController.text.trim(),

    // Optional for now
    busId: selectedBus,


    // TEMPORARY coordinates
    origin: LocationModel(
      name: originController.text.trim(),
      latitude: 0,
      longitude: 0,
    ),

    destination: LocationModel(
      name: destinationController.text.trim(),
      latitude: 0,
      longitude: 0,
    ),

    // Convert String stops → StopModel
    stops: List<StopModel>.from(stops),
    startLocation:
        originController.text.trim(),
        destinationName:
        destinationController.text.trim(),
  );
   debugPrint(
    "CREATING ROUTE: ${route.toJson()}",
  );


      

  // ===============================
  // CALL API
  // ===============================
  final success =
      await widget.controller.registerRoute(route);

  if (!mounted) return;

  // ===============================
  // SUCCESS
  // ===============================
  if (success) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Route created successfully"),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context);
  }

  // ===============================
  // FAILED
  // ===============================
  else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Failed to create route"),
        backgroundColor: Colors.red,
      ),
    );
  }
}
  // ===================================================
  // TIME PICKER
  // ===================================================

  Future<void> selectTime() async {

    final TimeOfDay? time =
        await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      setState(() {
        timeController.text =
            time.format(context);
      });
    }
  }

  // ===================================================
  // BUILD
  // ===================================================

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          const Color(0xFFF4F7FB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(
            Icons.arrow_back,
            color: Color(0xFF17233C),
            size: 30,
          ),
        ),

        title: const Text(
          'Add New Route',
          style: TextStyle(
            color: Color(0xFF17233C),
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          48,
          15,
          48,
          40,
        ),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            const Text(
              'Register a New Route',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17233C),
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Define route bounds, intermediate pickup points, and schedule timings.',
              style: TextStyle(
                fontSize: 17,
                height: 1.5,
                color: Color(0xFF596579),
              ),
            ),

            const SizedBox(height: 40),

            // ROUTE NAME
            _inputField(
              controller:
                  routeNameController,
              icon: Icons.route,
              hint: 'Route Name / ID',
            ),

            const SizedBox(height: 25),

            // ORIGIN
            _inputField(
              controller:
                  originController,
              icon:
                  Icons.circle_outlined,
              hint: 'Departure Origin',
              suffixIcon:
                  Icons.location_searching,
            ),

            const SizedBox(height: 25),

            // DESTINATION
            _inputField(
              controller:
                  destinationController,
              icon:
                  Icons.flag_outlined,
              hint: 'Route Destination',
              suffixIcon:
                  Icons.location_searching,
            ),

            const SizedBox(height: 25),

            // TIME
            _inputField(
              controller:
                  timeController,
              icon:
                  Icons.access_time,
              hint:
                  'Departure Timing',
              readOnly: true,
              onTap: selectTime,
            ),

            const SizedBox(height: 40),

            const Text(
              'Assign Bus (Optional)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17233C),
              ),
            ),

            const SizedBox(height: 14),

            _busDropdown(),

            const SizedBox(height: 40),

            const Text(
              'Intermediate Transit Stops',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17233C),
              ),
            ),

            const SizedBox(height: 14),

            _stopInput(),

            const SizedBox(height: 10),

            const Text(
              'Select a search result to add the stop with map coordinates.',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF596579),
              ),
            ),

            const SizedBox(height: 18),

            _pickMapButton(),

            const SizedBox(height: 20),

            _stopsContainer(),

            const SizedBox(height: 35),

            // CREATE BUTTON
            _createButton(),
          ],
        ),
      ),
    );
  }

  // ===================================================
  // INPUT FIELD
  // ===================================================

  Widget _inputField({
    required TextEditingController controller,
    required IconData icon,
    required String hint,
    IconData? suffixIcon,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {

    return Container(
      height: 95,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(22),
        border: Border.all(
          color:
              const Color(0xFFD8DEE8),
        ),
      ),

      child: TextField(
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,

        style: const TextStyle(
          fontSize: 19,
          color: Color(0xFF17233C),
        ),

        decoration:
            InputDecoration(
          border:
              InputBorder.none,

          prefixIcon: Icon(
            icon,
            color:
                const Color(0xFF1451A4),
            size: 32,
          ),

          suffixIcon:
              suffixIcon == null
                  ? null
                  : Icon(
                      suffixIcon,
                      color:
                          const Color(
                              0xFF596579),
                      size: 28,
                    ),

          hintText: hint,

          hintStyle:
              const TextStyle(
            fontSize: 19,
            color:
                Color(0xFF17233C),
          ),

          contentPadding:
              const EdgeInsets.symmetric(
            vertical: 30,
            horizontal: 10,
          ),
        ),
      ),
    );
  }

  // ===================================================
  // BUS DROPDOWN
  // ===================================================

  Widget _busDropdown() {

    return Container(
      height: 75,

      padding:
          const EdgeInsets.symmetric(
        horizontal: 20,
      ),

      decoration:
          BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(22),
        border: Border.all(
          color:
              const Color(0xFFD8DEE8),
        ),
      ),

      child:
          DropdownButtonHideUnderline(
        child:
            DropdownButton<String>(
          value: selectedBus,

          isExpanded: true,

          hint: const Row(
            children: [

              Icon(
                Icons.directions_bus,
                color:
                    Color(0xFF17233C),
                size: 30,
              ),

              SizedBox(width: 20),

              Text(
                'Select a bus...',
                style: TextStyle(
                  fontSize: 19,
                  color:
                      Color(0xFF596579),
                ),
              ),
            ],
          ),

          icon: const Icon(
            Icons.arrow_drop_down,
            size: 30,
          ),

          // No hardcoded bus data
          items: widget.busController.buses.map((bus) {
  return DropdownMenuItem<String>(
    value: bus.id,
    child: Text(
      '${bus.busNumber} - ${bus.busName}',
    ),
  );
}).toList(),

          onChanged: (value) {
            setState(() {
              selectedBus = value;
            });
          },
        ),
      ),
    );
  }

  // ===================================================
  // STOP INPUT
  // ===================================================

  Widget _stopInput() {

    return Container(
      height: 75,

      decoration:
          BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(22),
        border: Border.all(
          color:
              const Color(0xFFD8DEE8),
        ),
      ),

      child: TextField(
        controller: stopController,

        onSubmitted: (_) {
          addStop();
        },

        decoration:
            const InputDecoration(
          border:
              InputBorder.none,

          prefixIcon: Icon(
            Icons.search,
            color:
                Color(0xFF1451A4),
            size: 34,
          ),

          suffixIcon: Icon(
            Icons.location_searching,
            color:
                Color(0xFF596579),
            size: 30,
          ),

          hintText:
              'Search Stop Location',

          hintStyle:
              TextStyle(
            fontSize: 18,
            color:
                Color(0xFF17233C),
          ),

          contentPadding:
              EdgeInsets.symmetric(
            vertical: 22,
          ),
        ),
      ),
    );
  }

  // ===================================================
  // MAP BUTTON
  // ===================================================

  Widget _pickMapButton() {

    return Row(
      children: [

        Expanded(
          child: SizedBox(
            height: 65,

            child:
                OutlinedButton.icon(
              onPressed: () {
                // Map functionality later
              },

              icon: const Icon(
                Icons.map_outlined,
                color:
                    Color(0xFF1451A4),
                size: 30,
              ),

              label: const Text(
                'Pick on Map',
                style: TextStyle(
                  color:
                      Color(0xFF1451A4),
                  fontSize: 18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              style:
                  OutlinedButton.styleFrom(
                side:
                    const BorderSide(
                  color:
                      Color(0xFF1451A4),
                  width: 2,
                ),

                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                          20),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 16),

        SizedBox(
          height: 65,
          width: 65,

          child: ElevatedButton(
            onPressed: addStop,

            style:
                ElevatedButton.styleFrom(
              backgroundColor:
                  const Color(0xFF1451A4),

              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(
                        20),
              ),
            ),

            child: const Icon(
              Icons.add,
              color: Colors.white,
              size: 30,
            ),
          ),
        ),
      ],
    );
  }

  // ===================================================
  // STOPS
  // ===================================================

  Widget _stopsContainer() {

    if (stops.isEmpty) {

      return Container(
        width: double.infinity,

        padding:
            const EdgeInsets.all(25),

        decoration:
            BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(22),
          border: Border.all(
            color:
                const Color(0xFFD8DEE8),
          ),
        ),

        child: const Center(
          child: Text(
            'No stops added. Add at least one stop.',
            style: TextStyle(
              color:
                  Color(0xFF596579),
              fontSize: 16,
            ),
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,

      padding:
          const EdgeInsets.all(18),

      decoration:
          BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(22),
        border: Border.all(
          color:
              const Color(0xFFD8DEE8),
        ),
      ),

      child: Wrap(
        spacing: 10,
        runSpacing: 10,

        children:
            stops.map((stop) {

          return Chip(
            avatar:
                const Icon(
              Icons.location_on,
              color: Colors.red,
              size: 18,
            ),

            label: Text(stop.stopName),

            deleteIcon:
                const Icon(
              Icons.close,
              size: 18,
            ),

            onDeleted: () {
              setState(() {
                stops.remove(stop);
              });
            },
          );

        }).toList(),
      ),
    );
  }

  // ===================================================
  // CREATE BUTTON
  // ===================================================

  Widget _createButton() {

    return SizedBox(
      width: double.infinity,
      height: 70,

      child: Container(
        decoration:
            BoxDecoration(
          gradient:
              const LinearGradient(
            colors: [
              Color(0xFF1451A4),
              Color(0xFF3777D1),
            ],
          ),

          borderRadius:
              BorderRadius.circular(20),

          boxShadow: [
            BoxShadow(
              color:
                  const Color(0xFF1451A4)
                      .withOpacity(0.25),

              blurRadius: 15,

              offset:
                  const Offset(0, 7),
            ),
          ],
        ),

        child: ElevatedButton(
          onPressed: createRoute,

          style:
              ElevatedButton.styleFrom(
            backgroundColor:
                Colors.transparent,

            shadowColor:
                Colors.transparent,

            shape:
                RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(
                      20),
            ),
          ),

          child: const Text(
            'Create Route',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}