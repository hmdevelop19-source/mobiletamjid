enum TransactionType { topUp, expense, billPayment }
enum TransactionStatus { success, pending, failed }

class TransactionModel {
  final String id;
  final String referenceNo;
  final String title;
  final String category;
  final int amount;
  final String date;
  final TransactionType type;
  final TransactionStatus status;
  final String santriId;
  final String? bankName;
  final String? bankAccount;
  final String? accountHolder;
  final String? verifierName;
  final String? note;

  const TransactionModel({
    required this.id,
    required this.referenceNo,
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    required this.type,
    required this.status,
    required this.santriId,
    this.bankName,
    this.bankAccount,
    this.accountHolder,
    this.verifierName,
    this.note,
  });

  TransactionModel copyWith({
    TransactionStatus? status,
    String? verifierName,
    String? note,
  }) {
    return TransactionModel(
      id: id,
      referenceNo: referenceNo,
      title: title,
      category: category,
      amount: amount,
      date: date,
      type: type,
      status: status ?? this.status,
      santriId: santriId,
      bankName: bankName,
      bankAccount: bankAccount,
      accountHolder: accountHolder,
      verifierName: verifierName ?? this.verifierName,
      note: note ?? this.note,
    );
  }
}
