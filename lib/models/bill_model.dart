class BillItem {
  final String title;
  final int amount;

  const BillItem({required this.title, required this.amount});
}

class BillModel {
  final String id;
  final String invoiceNumber;
  final String title;
  final String period;
  final int totalAmount;
  final bool isPaid;
  final bool isPendingVerification;
  final String dueDate;
  final String? paidDate;
  final String santriId;
  final List<BillItem> items;

  const BillModel({
    required this.id,
    required this.invoiceNumber,
    required this.title,
    required this.period,
    required this.totalAmount,
    required this.isPaid,
    this.isPendingVerification = false,
    required this.dueDate,
    this.paidDate,
    required this.santriId,
    required this.items,
  });

  BillModel copyWith({
    bool? isPaid,
    bool? isPendingVerification,
    String? paidDate,
  }) {
    return BillModel(
      id: id,
      invoiceNumber: invoiceNumber,
      title: title,
      period: period,
      totalAmount: totalAmount,
      isPaid: isPaid ?? this.isPaid,
      isPendingVerification:
          isPendingVerification ?? this.isPendingVerification,
      dueDate: dueDate,
      paidDate: paidDate ?? this.paidDate,
      santriId: santriId,
      items: items,
    );
  }
}
