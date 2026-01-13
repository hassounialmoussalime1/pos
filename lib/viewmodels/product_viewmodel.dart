import 'package:finsync/data/models/product_model.dart';
import 'package:finsync/data/services/product_Service.dart';
import 'package:flutter/foundation.dart';

class ProductViewmodel extends ChangeNotifier {
  final ProductService _service = ProductService();
  List<ProductModel> products = [];
  List<ProductModel> filtredProducts = [];
  bool isLoading = false;
  Future<void> addProduct(
    String name,
    double price,
    double cost,
    double stock,
    int barcode,
  ) async {
    isLoading = true;
    try {
      ProductModel product = ProductModel(
        id: '',
        name: name,
        price: price,
        stock: stock,
        branchId: '',
        barcode: barcode,
        cost: cost,
      );

      _service.addProduct(product);
      isLoading = false;
    } catch (e) {
      isLoading = false;
    }
    getProducts();
    notifyListeners();
  }

  //get products
  Future<void> getProducts() async {
    try {
      isLoading = true;
      notifyListeners();
      products = await _service.getProduct();
      filtredProducts = products;
      isLoading = false;
    } catch (e) {
      if (kDebugMode) {
        print('eroore loading data : $e');
      }
      isLoading = false;
    }
    notifyListeners();
  }

  Future<void> editProduct(
    String name,
    double price,
    double cost,
    double stock,
    int barcode,
    String id,
  ) async {
    isLoading = true;
    try {
      ProductModel product = ProductModel(
        id: id,
        name: name,
        price: price,
        stock: stock,
        branchId: '',
        barcode: barcode,
        cost: cost,
      );

      _service.updateProduct(id, product);
      isLoading = false;
    } catch (e) {
      isLoading = false;
    }
    getProducts();
    notifyListeners();
  }

  //delete product
  void deleteProduct(String id) {
    isLoading = true;
    _service.deleteProduct(id);
    isLoading = false;
    getProducts();
    notifyListeners();
  }

  //search
  void search(String query) {
    isLoading = true;
    filtredProducts = products
        .where(
          (p) => p.name.contains(query) || p.barcode.toString().contains(query),
        )
        .toList();
    isLoading = false;
    notifyListeners();
  }
}
