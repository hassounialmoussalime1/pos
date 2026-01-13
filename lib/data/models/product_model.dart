class ProductModel {
  final String id;
  final String name;
  final double price;
  final int barcode;
  final double stock;
  final double cost;
  final String branchId;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.branchId,
    required this.barcode, required this.cost,
  });

  factory ProductModel.fromMap(Map<String, dynamic> map) => ProductModel(
    id: map['id'] ?? '',
    name: map['name'] ?? '',
    price: (map['price'] as num?)?.toDouble() ?? 0.0,
    barcode: map['barcode'] ?? 0,
    cost: map['cost'] ?? 0.0,
    stock: map['stock'] ?? 0,
    branchId: map['branchId'] ?? '',
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'price': price,
    'stock': stock,
    'branchId': branchId,
    'cost':cost,
    'barcode': barcode,
  };
}
