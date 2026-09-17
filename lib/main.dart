import 'package:bus_management/core/storage/bus_adapter.dart';
import 'package:bus_management/core/storage/hive_service.dart';
import 'package:bus_management/modules/splash/view/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';



Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(BusModelAdapter());

  final hiveService = HiveService();
  await hiveService.openBoxes();
  


  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashView(),
    );
  }
}
