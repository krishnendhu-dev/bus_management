import 'package:bus_management/modules/auth/model/student_model.dart';
import 'package:bus_management/services/api_service.dart';



class StudentController {
  // Initially empty.
  // Students will be added only from Add Student.
  final List<Student> students = [];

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