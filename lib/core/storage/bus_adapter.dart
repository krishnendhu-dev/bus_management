import 'package:bus_management/modules/auth/model/bus_model.dart';
import 'package:hive/hive.dart';


class BusModelAdapter extends TypeAdapter<BusModel> {
  @override
  final int typeId = 0;

  @override
  BusModel read(BinaryReader reader) {
    return BusModel(
      id: reader.read(),
      busNumber: reader.read(),
      busName: reader.read(),
      capacity: reader.read(),
      driverId: reader.read(),
      routeId: reader.read(),
    );
  }

  @override
  void write(BinaryWriter writer, BusModel obj) {
    writer.write(obj.id);
    writer.write(obj.busNumber);
    writer.write(obj.busName);
    writer.write(obj.capacity);
    writer.write(obj.driverId);
    writer.write(obj.routeId);
  }
}