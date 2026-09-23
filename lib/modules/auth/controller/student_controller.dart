import 'package:bus_management/modules/auth/model/student_model.dart';
import 'package:bus_management/modules/auth/model/tracking_model.dart';
import 'package:bus_management/services/api_service.dart';



class StudentController {
  // Initially empty.
  // Students will be added only from Add Student.
  final List<Student> students = [];
  TrackingModel? busTracking;

  Future<void> getStudents() async {
  try {
    final apiService = ApiService();

    final apiStudents = await apiService.getStudents();

    students.clear();
    students.addAll(apiStudents);

    print("TOTAL STUDENTS: ${students.length}");
  } catch (e) {
    print("GET STUDENTS CONTROLLER ERROR: $e");
  }
}

Future<void> getBusTracking(String busId) async {
  try {
    final apiService = ApiService();

    busTracking = await apiService.getBusTracking(busId);

    print("BUS TRACKING LOADED");
    print("BUS: ${busTracking?.busName}");
    print("LATITUDE: ${busTracking?.busLatitude}");
    print("LONGITUDE: ${busTracking?.busLongitude}");
  } catch (e) {
    print("GET BUS TRACKING CONTROLLER ERROR: $e");
    busTracking = null;
  }
}

Future<void> getMyBusTracking() async {
  try {
    final apiService = ApiService();

    busTracking = await apiService.getMyBusTracking();

    print("MY BUS TRACKING LOADED");
    print("BUS: ${busTracking?.busName}");
    print("BUS NUMBER: ${busTracking?.busNumber}");
    print("LATITUDE: ${busTracking?.busLatitude}");
    print("LONGITUDE: ${busTracking?.busLongitude}");
    print("LIVE: ${busTracking?.isLive}");
  } catch (e) {
    print("GET MY BUS TRACKING CONTROLLER ERROR: $e");
    busTracking = null;
  }
}

  void addStudent(Student student) {
    students.add(student);
  }

  void updateStudent(
    int index,
    Student student,
  ) {
    students[index] = student;
  }

  void deleteStudent(int index) {
    students.removeAt(index);
  }

  List<Student> searchStudents(String query) {
    if (query.trim().isEmpty) {
      return List.from(students);
    }

    final searchText = query.toLowerCase();

    return students.where((student) {
      return student.name
              .toLowerCase()
              .contains(searchText) ||
          student.admissionNumber
              .toLowerCase()
              .contains(searchText) ||
          student.department
              .toLowerCase()
              .contains(searchText);
    }).toList();
  }
}