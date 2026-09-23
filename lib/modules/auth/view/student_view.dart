import 'package:bus_management/core/storage/preferences_service.dart';
import 'package:bus_management/modules/auth/controller/student_controller.dart';
import 'package:bus_management/modules/auth/model/student_model.dart';
import 'package:bus_management/modules/auth/view/login_view.dart';
import 'package:bus_management/modules/auth/view/student_tracking_view.dart';
import 'package:bus_management/services/token_service.dart';
import 'package:flutter/material.dart';

import 'add_student_view.dart';

class StudentView extends StatefulWidget {
  const StudentView({
    super.key,
  });

  @override
  State<StudentView> createState() =>
      _StudentViewState();
}

class _StudentViewState
    extends State<StudentView> {

  final StudentController controller =
      StudentController();

  final TextEditingController searchController =
      TextEditingController();
    
  final PreferencesService preferencesService = 
      PreferencesService();

  List<Student> filteredStudents = [];

  

 @override
void initState() {
  super.initState();

  filteredStudents = controller.students;
  

  searchController.addListener(
    searchStudents,
  );

  controller.getStudents().then((_) {
    if (mounted) {
      setState(() {
        filteredStudents = controller.students;
      });
    }
  });
}

  void searchStudents() {
    setState(() {
      filteredStudents =
          controller.searchStudents(
        searchController.text,
      );
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // --------------------------------------------------
  // OPEN ADD STUDENT
  // --------------------------------------------------

 Future<void> openAddStudent() async {
  await Navigator.push<Student>(
    context,
    MaterialPageRoute(
      builder: (context) => const AddStudentView(),
    ),
  );

  if (!mounted) return;

  await controller.getStudents();

  setState(() {
    filteredStudents =
        controller.searchStudents(searchController.text);
  });
}

  // --------------------------------------------------
  // DELETE
  // --------------------------------------------------

  void deleteStudent(int index) {

    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          title:
              const Text("Delete Student"),

          content: const Text(
            "Are you sure you want to delete this student?",
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child:
                  const Text("Cancel"),
            ),

            ElevatedButton(
              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.red,
              ),

              onPressed: () {

                setState(() {
                  controller.deleteStudent(
                    index,
                  );

                  filteredStudents =
                      controller.searchStudents(
                    searchController.text,
                  );
                });

                Navigator.pop(context);
              },

              child: const Text(
                "Delete",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // --------------------------------------------------
  // MAIN UI
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          const Color(0xffF7F8FB),

      appBar: AppBar(
        backgroundColor:
            const Color(0xffF7F8FB),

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
          "Student Dashboard",
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [

          IconButton(
            onPressed: () async {
              await controller.getStudents();
              if (!mounted) return;

              setState(() {
                filteredStudents =
        controller.searchStudents(searchController.text);
              });
            },

            icon: const Icon(
              Icons.refresh,
              color: Colors.black,
              size: 30,
            ),
          ),

          IconButton(
    icon: const Icon(Icons.logout),
    tooltip: "Logout",
  onPressed: () async {
  await preferencesService.clearLoginData();
  await TokenService.clearToken();

  if (!mounted) return;

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => const LoginView(),
    ),
  );
},
  ),

        ],
      ),

      body: Column(
        children: [

          // SEARCH
          Padding(
            padding:
                const EdgeInsets.fromLTRB(
              20,
              20,
              20,
              15,
            ),

            child: TextField(
              controller:
                  searchController,

              decoration:
                  InputDecoration(
                hintText:
                    "Search by name, admission no, department...",

                prefixIcon:
                    const Icon(
                  Icons.search,
                  size: 34,
                  color:
                      Color(0xff1455A0),
                ),

                filled: true,

                fillColor: Colors.white,

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    22,
                  ),

                  borderSide:
                      const BorderSide(
                    color:
                        Color(0xffD5D9E0),
                  ),
                ),

                enabledBorder:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    22,
                  ),

                  borderSide:
                      const BorderSide(
                    color:
                        Color(0xffD5D9E0),
                  ),
                ),
              ),
            ),
          ),

          // STUDENT LIST
          Expanded(
            child:
                filteredStudents.isEmpty
                    ? _emptyState()
                    : ListView.builder(
                        padding:
                            const EdgeInsets
                                .symmetric(
                          horizontal: 20,
                        ),

                        itemCount:
                            filteredStudents
                                .length,

                        itemBuilder:
                            (context, index) {

                          final student =
                              filteredStudents[
                                  index];

                          final realIndex =
                              controller
                                  .students
                                  .indexOf(
                                student,
                              );

                          return _studentCard(
                            student,
                            realIndex,
                          );
                        },
                      ),
          ),
        ],
      ),

      // PLUS BUTTON
      floatingActionButton:
          FloatingActionButton(
        backgroundColor:
            const Color(0xff1250A4),

        onPressed:
            openAddStudent,

        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 35,
        ),
      ),
    );
  }

  // --------------------------------------------------
  // EMPTY STATE
  // --------------------------------------------------

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          Icon(
            Icons.school_outlined,
            size: 80,
            color:
                Colors.grey.shade400,
          ),

          const SizedBox(height: 15),

          const Text(
            "No students found",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "Tap + to add a student",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // STUDENT CARD
  // --------------------------------------------------

  Widget _studentCard(
    Student student,
    int index,
  ) {
    return Card(
      margin:
          const EdgeInsets.only(
        bottom: 20,
      ),

      elevation: 0,

      shape:
          RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(28),

        side: const BorderSide(
          color:
              Color(0xffD5D9E0),
        ),
      ),

      child: Padding(
        padding:
            const EdgeInsets.all(20),

        child: Column(
          children: [

            // TOP
            Row(
              children: [

                CircleAvatar(
                  radius: 48,

                  backgroundColor:
                      const Color(
                    0xffEEE8FA,
                  ),

                  child: const Icon(
                    Icons.school,
                    size: 52,
                    color:
                        Colors.deepPurple,
                  ),
                ),

                const SizedBox(width: 18),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      Text(
                        student.name,
                        style:
                            const TextStyle(
                          fontSize: 23,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 5,
                      ),

                      Text(
                        "Adm. No: ${student.admissionNumber}",
                        style:
                            const TextStyle(
                          fontSize: 17,
                          color:
                              Colors.grey,
                        ),
                      ),

                      const SizedBox(
                        height: 5,
                      ),

                      Text(
                        "Dept: ${student.department}",
                        style:
                            const TextStyle(
                          fontSize: 17,
                          fontWeight:
                              FontWeight.bold,
                          color:
                              Color(
                            0xff1455A0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                IconButton(
                  onPressed: () {
                    // Edit will be added next
                  },

                  icon:
                      const Icon(
                    Icons.edit_outlined,
                    color:
                        Color(0xff1976D2),
                    size: 30,
                  ),
                ),

                IconButton(
                  onPressed: () {
                    deleteStudent(
                      index,
                    );
                  },

                  icon:
                      const Icon(
                    Icons.delete_outline,
                    color: Colors.red,
                    size: 30,
                  ),
                ),
              ],
            ),

            const Divider(
              height: 30,
            ),

            // EMAIL
            Row(
              children: [

                const Icon(
                  Icons.email_outlined,
                  color: Colors.grey,
                ),

                const SizedBox(
                  width: 10,
                ),

                Expanded(
                  child: Text(
                    student.email,
                    style:
                        const TextStyle(
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 14,
            ),

            // PHONE
            Row(
              children: [

                const Icon(
                  Icons.phone_outlined,
                  color: Colors.grey,
                ),

                const SizedBox(
                  width: 10,
                ),

                Text(
                  student.phone,
                  style:
                      const TextStyle(
                    fontSize: 16,
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 18,
            ),

            // BUS + ROUTE
            Row(
              children: [

                Expanded(
                  child: _infoBox(
                    icon:
                        Icons.directions_bus,
                    text:
                        "Bus: ${student.bus}",
                    color:
                        Colors.green,
                  ),
                ),

                const SizedBox(
                  width: 12,
                ),

                Expanded(
                  child: _infoBox(
                    icon:
                        Icons.alt_route,
                    text:
                        "Route: ${student.route}",
                    color:
                        const Color(
                      0xff1455A0,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 14,
            ),

            // FEES
            Row(
              children: [

                Expanded(
                  child: _feeBox(
                    title:
                        "Total Amount",
                    amount:
                        student.totalAmount,
                    color:
                        Colors.black87,
                  ),
                ),

                const SizedBox(
                  width: 12,
                ),

                Expanded(
                  child: _feeBox(
                    title:
                        "Pending",
                    amount:
                        student.pendingAmount,
                    color:
                        student.pendingAmount ==
                                0
                            ? Colors.green
                            : Colors.red,
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 10,
            ),

            Align(
              alignment:
                  Alignment.centerLeft,

              child: Text(
                "Paid: \$${student.paidAmount.toStringAsFixed(2)} • "
                "${student.paymentStatus}",

                style:
                    const TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                ),
              ),
            ),

            const SizedBox(height: 16),

SizedBox(
  width: double.infinity,
  child: ElevatedButton.icon(
   onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const StudentTrackingView(),
    ),
  );
},
    icon: const Icon(Icons.location_on_outlined),
    label: const Text("Track Bus"),
  ),
),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // INFO BOX
  // --------------------------------------------------

  Widget _infoBox({
    required IconData icon,
    required String text,
    required Color color,
  }) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 15,
      ),

      decoration:
          BoxDecoration(
        borderRadius:
            BorderRadius.circular(13),

        border: Border.all(
          color:
              color.withOpacity(0.25),
        ),
      ),

      child: Row(
        children: [

          Icon(
            icon,
            color: color,
            size: 26,
          ),

          const SizedBox(
            width: 8,
          ),

          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: color,
                fontWeight:
                    FontWeight.bold,
                fontSize: 15,
              ),
              overflow:
                  TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // FEE BOX
  // --------------------------------------------------

  Widget _feeBox({
    required String title,
    required double amount,
    required Color color,
  }) {
    return Container(
      padding:
          const EdgeInsets.all(14),

      decoration:
          BoxDecoration(
        borderRadius:
            BorderRadius.circular(13),

        border: Border.all(
          color:
              color.withOpacity(0.2),
        ),
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Text(
            title,
            style:
                const TextStyle(
              fontSize: 15,
              color: Colors.grey,
            ),
          ),

          const SizedBox(
            height: 5,
          ),

          Text(
            "\$${amount.toStringAsFixed(2)}",
            style: TextStyle(
              fontSize: 21,
              fontWeight:
                  FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}