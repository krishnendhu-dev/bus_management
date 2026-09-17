import 'package:bus_management/modules/auth/model/bus_model.dart';
import 'package:hive/hive.dart';

class HiveService {
  Future<void> openBoxes() async {
    await Hive.openBox<BusModel>('buses');

    
  }
  Future<void> saveBus(BusModel bus) async {
  final box = Hive.box<BusModel>('buses');

  await box.put(bus.id, bus);
}

Future<BusModel?> getBus(String id) async {
  final box = Hive.box<BusModel>('buses');

  return box.get(id);
}
Future<void> testHive() async {
    final bus = BusModel(
      id: '1',
      busNumber: 'KL-13-AB-1234',
      busName: 'AJ Travel',
      capacity: 50,
      driverId: '10',
      routeId: '5',
    );

    await saveBus(bus);

  final savedBus = await getBus(bus.id);

  print('HIVE BUS: ${savedBus?.busName}');
    print('HIVE CAPACITY: ${savedBus?.capacity}');
}

Future<void> testBusModel() async {
  final box = Hive.box<BusModel>('buses');

  final bus = BusModel(
    id: '1',
    busNumber: 'KL-13-AB-1234',
    busName: 'AJ Travel',
    capacity: 50,
    driverId: '10',
    routeId: '5',
  );

  await box.put(bus.id, bus);

  final savedBus = box.get(bus.id);

  print('HIVE BUS: ${savedBus?.busName}');
  print('HIVE CAPACITY: ${savedBus?.capacity}');
}
}