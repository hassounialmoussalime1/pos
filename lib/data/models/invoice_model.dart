import 'package:finsync/data/models/imvoice_item_model.dart';

class InvoiceModel {
  final String id;
  final String branchId;
  final String invNbr;
  final String userId;
  final String customerName;
  final double total;
  final DateTime date;
  final bool isReturned;
  final List<InvoiceItem> items; // قائمة المنتجات والكميات

  InvoiceModel({
    required this.id,
    required this.branchId,
    required this.userId,
    required this.customerName,
    required this.total,
    required this.date,
    required this.items,
    required this.invNbr,
    required this.isReturned,
  });

  // تحويل من Map (مثل Firestore)
  factory InvoiceModel.fromMap(Map<String, dynamic> map) {
    return InvoiceModel(
      id: map['id'] ?? '',
      branchId: map['branchId'] ?? '',
      userId: map['userId'] ?? '',
      customerName: map['customerName'] ?? '',
      total: (map['total'] as num?)?.toDouble() ?? 0.0,
      date: map['date'] != null ? DateTime.parse(map['date']) : DateTime.now(),
      items: map['items'] != null
          ? List<InvoiceItem>.from(
              (map['items'] as List).map((x) => InvoiceItem.fromMap(x)),
            )
          : [],
      invNbr: map['invNbr'],
      isReturned: map['isReturned'] ?? false,
    );
  }

  // تحويل لـ Map (للحفظ في DB)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'branchId': branchId,
      'userId': userId,
      'customerName': customerName,
      'total': total,
      'date': date.toIso8601String(),
      'items': items.map((item) => item.toMap()).toList(),
      'isReturned':isReturned,
      'invNbr': invNbr,
    };
  }
}
