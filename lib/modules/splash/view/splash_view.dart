import 'package:bus_management/modules/splash/controller/splash_controller.dart';
import 'package:flutter/material.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  final SplashController controller = SplashController();

  @override
  void initState() {
    super.initState();
    controller.startSplash(context);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 27, 15, 123),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromARGB(255, 130, 133, 223),
                border: Border.all(
                  color: Color.fromARGB(255, 236, 208, 244),
                  width: 3,
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.directions_bus,
                  size: 100,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              "College Bus Management",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 15),
            Text("Safe, Reliable & Smart Transportation", style: TextStyle(color: Colors.white,fontSize: 12,))
          ],
        ),
      ),
    );
  }
}