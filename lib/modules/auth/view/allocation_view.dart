import 'package:bus_management/modules/auth/controller/student_controller.dart';
import 'package:flutter/material.dart';

class AllocationView extends StatefulWidget {
  const AllocationView({super.key});

  @override
  State<AllocationView> createState() => _AllocationViewState();
}

class _AllocationViewState extends State<AllocationView> {

  final StudentController studentController = StudentController();

  @override
void initState() {
  super.initState();
  loadStudents();
}

Future<void> loadStudents() async {
  await studentController.getStudents();

  if (!mounted) return;

  setState(() {});
}
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Allocation'),
      ),
     body: Padding(
  padding: const EdgeInsets.all(20),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Student Allocation',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 8),

      const Text(
        'View bus, route, driver and stop details of students.',
        style: TextStyle(
          color: Colors.grey,
        ),
      ),

      const SizedBox(height: 24),

      Expanded(
        child: ListView.builder(
          itemCount: studentController.students.length,
          itemBuilder: (context, index) {
            final student = studentController.students[index];

            return Card(
              margin: const EdgeInsets.only(bottom: 14),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      'Admission No: ${student.admissionNumber}',
                    ),

                    const Divider(height: 24),

                    Text(
                      'Bus: ${student.bus.isEmpty ? 'Not assigned' : student.bus}',
                    ),

                    const SizedBox(height: 6),

                    Text(
                      'Route: ${student.route.isEmpty ? 'Not assigned' : student.route}',
                    ),

                    const SizedBox(height: 6),

                    Text(
                      'Stop: ${student.assignedStopId.isEmpty ? 'Not assigned' : student.assignedStopId}',
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Driver: Not available',
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    ],
  ),
),
    );
  }
}