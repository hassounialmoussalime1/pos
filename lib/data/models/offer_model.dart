class OfferModel {
  final String id;
  final String offerName;
  final String offerDetail;
  final List<OfferItem> items;
  final double price;
  final bool isAvailable;

  OfferModel({
    required this.id,
    required this.offerName,
    required this.offerDetail,
    required this.items,
    required this.price,
    required this.isAvailable,
  });

  factory OfferModel.fromMap(Map<String, dynamic> map) {
    return OfferModel(
      id: map['id'] ?? '',
      offerName: map['offerName'] ?? '',
      offerDetail: map['offerDetail'] ?? '',
      items: (map['items'] as List<dynamic>?)
              ?.map((e) => OfferItem.fromMap(Map<String, dynamic>.from(e)))
              .toList() ??
          [],
      price: (map['price'] ?? 0).toDouble(),
      isAvailable: map['isAvailable'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'offerName': offerName,
      'offerDetail': offerDetail,
      'items': items.map((item) => item.toMap()).toList(),
      'price': price,
      'isAvailable': isAvailable,
    };
  }
}

class OfferItem {
  final String nameItem;
  final String itemId;
  double qty;

  OfferItem({
    required this.nameItem,
    required this.itemId,
    required this.qty,
  });

  factory OfferItem.fromMap(Map<String, dynamic> map) {
    return OfferItem(
      nameItem: map['nameItem'] ?? '',
      itemId: map['itemId'] ?? '',
      qty: (map['qty'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nameItem': nameItem,
      'itemId': itemId,
      'qty': qty,
    };
  }
}
