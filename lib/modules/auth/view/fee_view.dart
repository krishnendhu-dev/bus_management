import 'package:bus_management/modules/auth/controller/fee_controller.dart';
import 'package:bus_management/modules/auth/controller/student_controller.dart';
import 'package:bus_management/modules/auth/model/student_model.dart';
import 'package:flutter/material.dart';


class FeeView extends StatefulWidget {
  final StudentController studentController;

  const FeeView({
    super.key,
    required this.studentController,
  });

  @override
  State<FeeView> createState() => _FeeViewState();
}

class _FeeViewState extends State<FeeView> {
  late FeeController controller;

  final TextEditingController searchController =
      TextEditingController();

  List<Student> filteredStudents = [];

  @override
  void initState() {
    super.initState();

    controller = FeeController();

    filteredStudents = [];

    searchController.addListener(
      searchStudents,
    );
    loadStudents();
  }

  Future<void> loadStudents() async {
  await widget.studentController.getStudents();

  if (!mounted) return;

  setState(() {
    filteredStudents =
        widget.studentController.searchStudents("");
  });
}

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // --------------------------------------------------
  // SEARCH
  // --------------------------------------------------

  void searchStudents() {
    setState(() {
      filteredStudents = widget.studentController.searchStudents(
        searchController.text,
      );
    });
  }

  // --------------------------------------------------
  // ADD PAYMENT
  // --------------------------------------------------

  void showPaymentDialog(Student student) {
    final TextEditingController amountController =
        TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title: Text(
            "Add Payment",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                student.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                "Pending: ₹${student.pendingAmount.toStringAsFixed(2)}",
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,

                decoration: InputDecoration(
                  labelText: "Payment Amount",
                  prefixText: "₹ ",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff1250A4),
                foregroundColor: Colors.white,
              ),

              onPressed: () {
                final amount = double.tryParse(
                  amountController.text.trim(),
                );

                if (amount == null || amount <= 0) {
                  return;
                }

                if (amount > student.pendingAmount) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Payment cannot be greater than pending amount",
                      ),
                    ),
                  );

                  return;
                }

                setState(() {
                  student.paidAmount += amount;
                });

                Navigator.pop(context);
              },

              child: const Text("Add Payment"),
            ),
          ],
        );
      },
    );
  }

  // --------------------------------------------------
  // MAIN VIEW
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FB),

      appBar: AppBar(
        backgroundColor: const Color(0xffF7F8FB),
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
          "Fee Management",
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {
              searchStudents();
            },

            icon: const Icon(
              Icons.refresh,
              color: Colors.black,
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
              20,
              20,
              20,
              15,
            ),

            child: TextField(
              controller: searchController,

              decoration: InputDecoration(
                hintText:
                    "Search by name, admission no, department...",

                hintStyle: const TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),

                prefixIcon: const Icon(
                  Icons.search,
                  size: 32,
                  color: Color(0xff1455A0),
                ),

                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22),
                  borderSide: const BorderSide(
                    color: Color(0xffD5D9E0),
                  ),
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22),
                  borderSide: const BorderSide(
                    color: Color(0xffD5D9E0),
                  ),
                ),
              ),
            ),
          ),

          // LIST
          Expanded(
            child: filteredStudents.isEmpty
                ? _emptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                    ),

                    itemCount: filteredStudents.length,

                    itemBuilder: (context, index) {
                      final student =
                          filteredStudents[index];

                      return _feeCard(student);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // EMPTY STATE
  // --------------------------------------------------

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Icon(
            Icons.payments_outlined,
            size: 75,
            color: Colors.grey.shade400,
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
            "Add students from Student Management",
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // FEE CARD
  // --------------------------------------------------

  Widget _feeCard(Student student) {
    final bool isPaid =
        student.pendingAmount == 0;

    return Card(
      margin: const EdgeInsets.only(
        bottom: 20,
      ),

      elevation: 0,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),

        side: const BorderSide(
          color: Color(0xffD5D9E0),
        ),
      ),

      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [
            // STUDENT INFORMATION
            Row(
              children: [
                CircleAvatar(
                  radius: 38,

                  backgroundColor:
                      const Color(0xffEEE8FA),

                  child: const Icon(
                    Icons.school,
                    size: 40,
                    color: Colors.deepPurple,
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [
                      Text(
                        student.name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        "Adm. No: ${student.admissionNumber}",
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        student.department,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Color(0xff1455A0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const Divider(
              height: 30,
            ),

            // TOTAL / PAID
            Row(
              children: [
                Expanded(
                  child: _amountBox(
                    title: "Total Amount",
                    amount: student.totalAmount,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: _amountBox(
                    title: "Paid Amount",
                    amount: student.paidAmount,
                    color: Colors.green,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // PENDING
            _pendingBox(student),

            const SizedBox(height: 15),

            // STATUS
            Row(
              children: [
                const Text(
                  "Payment Status:",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(width: 8),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),

                  decoration: BoxDecoration(
                    color: isPaid
                        ? Colors.green.withOpacity(0.12)
                        : student.paymentStatus ==
                                "Partial"
                            ? Colors.orange.withOpacity(0.12)
                            : Colors.red.withOpacity(0.12),

                    borderRadius:
                        BorderRadius.circular(20),
                  ),

                  child: Text(
                    student.paymentStatus,

                    style: TextStyle(
                      fontWeight: FontWeight.bold,

                      color: isPaid
                          ? Colors.green
                          : student.paymentStatus ==
                                  "Partial"
                              ? Colors.orange
                              : Colors.red,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // PAY BUTTON
            if (!isPaid)
              SizedBox(
                width: double.infinity,

                child: ElevatedButton.icon(
                  onPressed: () {
                    showPaymentDialog(student);
                  },

                  icon: const Icon(
                    Icons.payments_outlined,
                  ),

                  label: const Text(
                    "Pay Fee",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xff1250A4),

                    foregroundColor:
                        Colors.white,

                    padding:
                        const EdgeInsets.symmetric(
                      vertical: 15,
                    ),

                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // AMOUNT BOX
  // --------------------------------------------------

  Widget _amountBox({
    required String title,
    required double amount,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),

        border: Border.all(
          color: color.withOpacity(0.18),
        ),
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            "₹${amount.toStringAsFixed(2)}",
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // PENDING BOX
  // --------------------------------------------------

  Widget _pendingBox(Student student) {
    final bool paid =
        student.pendingAmount == 0;

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),

        color: paid
            ? Colors.green.withOpacity(0.06)
            : Colors.red.withOpacity(0.06),

        border: Border.all(
          color: paid
              ? Colors.green.withOpacity(0.25)
              : Colors.red.withOpacity(0.25),
        ),
      ),

      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

        children: [
          const Text(
            "Pending Amount",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),

          Text(
            "₹${student.pendingAmount.toStringAsFixed(2)}",

            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: paid
                  ? Colors.green
                  : Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}