import 'package:bus_management/modules/auth/model/fee_model.dart';



class FeeController {
  // Initially empty
  final List<Fee> fees = [];

  // Add fee only from Add Fee section
  void addFee(Fee fee) {
    fees.add(fee);
  }

  // Update fee
  void updateFee(int index, Fee fee) {
    fees[index] = fee;
  }

  // Delete fee
  void deleteFee(int index) {
    fees.removeAt(index);
  }

  // Search fee records
  List<Fee> searchFees(String query) {
    if (query.trim().isEmpty) {
      return List.from(fees);
    }

    final searchText = query.toLowerCase();

    return fees.where((fee) {
      final matchesStudentName =
          fee.studentName.toLowerCase().contains(searchText);

      final matchesAdmissionNumber =
          fee.admissionNumber.toLowerCase().contains(searchText);

      return matchesStudentName || matchesAdmissionNumber;
    }).toList();
  }
}