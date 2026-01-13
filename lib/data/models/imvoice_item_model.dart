import 'package:finsync/data/models/product_model.dart';

class InvoiceItem {
  final ProductModel? product; // ممكن يكون null
  final String namepr;
  final double priceOfOne;
  final String? offerId;
  final String productId;
  double qty;

  InvoiceItem({
    this.product,
    this.qty = 1,
    required this.namepr,
    required this.priceOfOne,
    required this.productId, this.offerId,
  });

  double get total => priceOfOne * qty;

  // ====== تحويل من Map ======
  factory InvoiceItem.fromMap(Map<String, dynamic> map) {
    return InvoiceItem(
      product: null, // ما نخزن الـProduct كامل بالـDB
      namepr: map['namepr'] ?? '',
      priceOfOne: (map['priceOfOne'] as num).toDouble(),
      productId: map['productId'] ?? '',
      qty: map['qty'] ?? 1,
      offerId: map['offerId'] ??'',
    );
  }

  // ====== تحويل لـ Map ======
  Map<String, dynamic> toMap() {
    return {
      'namepr': namepr,
      'priceOfOne': priceOfOne,
      'productId': productId,
      'qty': qty,
      'offerId' :offerId ,
      'total': total,
    };
  }
}
