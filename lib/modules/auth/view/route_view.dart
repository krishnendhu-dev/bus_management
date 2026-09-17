import 'package:bus_management/modules/auth/controller/bus_controller.dart';
import 'package:bus_management/modules/auth/view/add_route_view.dart';
import 'package:flutter/material.dart';

import '../controller/route_controller.dart';
import '../model/route_model.dart';

class RouteView extends StatefulWidget {
  final RouteController controller;
  final BusController busController;

  const RouteView({
    super.key,
    required this.controller,
     required this.busController,
  });

  @override
  State<RouteView> createState() => _RouteViewState();
}

class _RouteViewState extends State<RouteView> {
  final TextEditingController searchController =
      TextEditingController();

  List<RouteModel> filteredRoutes = [];

  @override
  void initState() {
    super.initState();

    // widget.controller.getRoutes();

    // filteredRoutes = widget.controller.routes;

    widget.controller.addListener(_refreshRoutes);
    searchController.addListener(_searchRoutes);
    _loadRoutes();
  }

  Future<void> _loadRoutes() async {
  await widget.controller.getRoutes();

  if (!mounted) return;

  _searchRoutes();
}

  void _refreshRoutes() {
    _searchRoutes();
  }

  void _searchRoutes() {
    final query =
        searchController.text.trim().toLowerCase();

    final routes = widget.controller.routes;

    if (!mounted) return;

    setState(() {
      if (query.isEmpty) {
        filteredRoutes = List.from(routes);
      } else {
        filteredRoutes = routes.where((route) {
          return route.routeName.toLowerCase()
                  .contains(query) ||
              route.origin.name.toLowerCase()
                  .contains(query) ||
              route.destination.name
                  .toLowerCase()
                  .contains(query) ||
              route.stops.any(
                (stop) =>
                    stop.stopName.toLowerCase().contains(query),
              );
        }).toList();
      }
    });
  }

  @override
  void dispose() {
    widget.controller.removeListener(_refreshRoutes);

    searchController.removeListener(_searchRoutes);
    searchController.dispose();

    super.dispose();
  }

  void _openAddRoute() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddRouteView(
          controller: widget.controller,
          busController: widget.busController,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),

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
          'Transit Routes',
          style: TextStyle(
            color: Color(0xFF17233C),
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () async {
              await _loadRoutes();
            },
            icon: const Icon(
              Icons.refresh,
              color: Color(0xFF17233C),
              size: 30,
            ),
          ),
        ],
      ),

      body: Column(
        children: [

          // SEARCH
          Padding(
            padding: const EdgeInsets.fromLTRB(
              32,
              30,
              32,
              20,
            ),
            child: _buildSearchBox(),
          ),

          // ROUTES
          Expanded(
            child: filteredRoutes.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(
                      32,
                      0,
                      32,
                      100,
                    ),
                    itemCount: filteredRoutes.length,
                    itemBuilder: (context, index) {
                      final route =
                          filteredRoutes[index];

                      return RouteCard(
                        route: route,
                        onDelete: () {
                          widget.controller
                              .deleteRoute(route);
                        },
                      );
                    },
                  ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF1451A4),
        onPressed: _openAddRoute,
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 32,
        ),
      ),
    );
  }

  Widget _buildSearchBox() {
    return Container(
      height: 70,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFD8DEE8),
        ),
      ),

      child: Row(
        children: [

          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 22,
            ),
            child: Icon(
              Icons.search,
              color: Color(0xFF1451A4),
              size: 34,
            ),
          ),

          Expanded(
            child: TextField(
              controller: searchController,

              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText:
                    'Search by routes, stops, locations...',
                hintStyle: TextStyle(
                  color: Color(0xFF8992A3),
                  fontSize: 17,
                ),
              ),
            ),
          ),

          IconButton(
            onPressed: () {
              searchController.clear();
            },
            icon: const Icon(
              Icons.close,
              color: Color(0xFF17233C),
              size: 30,
            ),
          ),

          const SizedBox(width: 10),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Text(
        'No routes available',
        style: TextStyle(
          fontSize: 18,
          color: Color(0xFF596579),
        ),
      ),
    );
  }
}


// =====================================================
// ROUTE CARD
// =====================================================

class RouteCard extends StatelessWidget {
  final RouteModel route;
  final VoidCallback onDelete;

  const RouteCard({
    super.key,
    required this.route,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),

      padding: const EdgeInsets.all(28),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: const Color(0xFFD8DEE8),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          // TOP
         Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Container(
      width: 88,
      height: 88,
      decoration: BoxDecoration(
        color: const Color(0xFFE9DDF7),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Icon(
        Icons.alt_route,
        color: Colors.deepPurple,
        size: 45,
      ),
    ),
    const SizedBox(width: 22),

    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            route.routeName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF17233C),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Schedule: ${route.timing}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1451A4),
            ),
          ),
        ],
      ),
    ),

    const SizedBox(width: 5),

    Column(
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.edit,
            color: Color(0xFF2580C8),
            size: 30,
          ),
        ),
        IconButton(
          onPressed: onDelete,
          icon: const Icon(
            Icons.delete_outline,
            color: Colors.red,
            size: 32,
          ),
        ),
      ],
    ),
  ],
),

          const SizedBox(height: 20),

          const Divider(),

          const SizedBox(height: 18),

          // ORIGIN AND DESTINATION
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,

            child: Row(
              children: [

                const Icon(
                  Icons.circle_outlined,
                  color: Colors.green,
                  size: 24,
                ),

                const SizedBox(width: 10),

                Text(
                  route.origin.name,
                  style: const TextStyle(
                    fontSize: 17,
                    color: Color(0xFF596579),
                  ),
                ),

                const SizedBox(width: 14),

                const Icon(
                  Icons.arrow_forward,
                  color: Color(0xFF17233C),
                  size: 24,
                ),

                const SizedBox(width: 14),

                const Icon(
                  Icons.location_on,
                  color: Colors.red,
                  size: 24,
                ),

                const SizedBox(width: 8),

                Text(
                  route.destination.name,
                  style: const TextStyle(
                    fontSize: 17,
                    color: Color(0xFF596579),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            'Stops:',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF596579),
            ),
          ),

          const SizedBox(height: 12),

          // STOPS
          Wrap(
            spacing: 10,
            runSpacing: 10,

            children: route.stops.map((stop) {
              return Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 9,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(25),
                  border: Border.all(
                    color: const Color(0xFFD8DEE8),
                  ),
                ),

                child: Row(
                  mainAxisSize: MainAxisSize.min,

                  children: [

                    const Icon(
                      Icons.location_on,
                      color: Colors.red,
                      size: 18,
                    ),

                    const SizedBox(width: 5),

                   Flexible(
  child: Text(
    stop.stopName,
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: const TextStyle(
      fontSize: 15,
      color: Color(0xFF17233C),
    ),
  ),
),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}