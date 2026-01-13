enum AccountingEntriesType { income, refund, expense }

class AccountingEntriesModel {
  final String id;
  final AccountingEntriesType type;
  final String payementMethode;
  final String invoiceId;
  final double amount;
  final DateTime createAt;
  final String note;

  AccountingEntriesModel({
    required this.id,
    required this.type,
    required this.payementMethode,
    required this.invoiceId,
    required this.note,
    required this.amount,
    required this.createAt,
  });
  factory AccountingEntriesModel.fromMap(Map<String, dynamic> map) {
    return AccountingEntriesModel(
      id: map['id'] ?? '',
      type: AccountingEntriesType.values.firstWhere(
        (type) => type.name == map['type'],
        orElse: () => AccountingEntriesType.income,
      ),
      payementMethode: map['payementMethode'] ?? '',
      invoiceId: map['invoiceId'] ?? '',
      note: map['note'] ?? '',
      amount: (map['amount'] ?? 0).toDouble(),
      createAt: map['createAt'] != null
          ? DateTime.parse(map['createAt'])
          : DateTime.now(),
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type.name,
      'payementMethode': payementMethode,
      'invoiceId': invoiceId,
      'note': note,
      'amount': amount,
      'createAt': createAt.toIso8601String(),
    };
  }
}
