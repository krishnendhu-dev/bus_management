class Fee {
  String studentName;
  String admissionNumber;
  double totalAmount;
  double paidAmount;

  Fee({
    required this.studentName,
    required this.admissionNumber,
    required this.totalAmount,
    required this.paidAmount,
  });

  double get pendingAmount {
    return totalAmount - paidAmount;
  }

  String get paymentStatus {
    if (paidAmount == 0) {
      return "Pending";
    }

    if (paidAmount >= totalAmount) {
      return "Paid";
    }

    return "Partial";
  }
}