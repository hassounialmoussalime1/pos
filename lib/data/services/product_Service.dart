
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:finsync/core/firebase_constant.dart';
import 'package:finsync/data/models/product_model.dart';
import 'package:flutter/foundation.dart';

class ProductService {
  final FirebaseConstant _firebaseConstatnt = FirebaseConstant();

  // Add product with auto-generated ID saved in the model
  Future<void> addProduct(ProductModel product) async {
    try {
      // Create a new doc reference with auto-generated ID
      final docRef = _firebaseConstatnt.colelctionProduct.doc();
      final id = docRef.id;

      final pr = product.toMap();
      pr['id'] = id;

      // Save product to Firestore
      await docRef.set(pr);
    } catch (e) {
      if (kDebugMode) {
        print('Error adding product: $e');
      }
      rethrow;
    }
  }

  //get product
  Future<List<ProductModel>> getProduct() async {
    try {
      final docs = await _firebaseConstatnt.colelctionProduct.get();
      final products = docs.docs
          .map(
            (doc) => ProductModel.fromMap(doc.data() as Map<String, dynamic>),
          )
          .toList();
      return products;
    } catch (e) {
      if (kDebugMode) {
        print('Error getting products: $e');
      }
      return [];
    }
  }

  //update product
  Future<void> updateProduct(String id, ProductModel product) async {
    try {
      await _firebaseConstatnt.colelctionProduct
          .doc(id)
          .update(product.toMap());
    } catch (e) {
      if (kDebugMode) {
        print('errore update this product : $e');
      }
    }
  }

  //delete product
  Future<void> deleteProduct(String id) async {
    try {
      _firebaseConstatnt.colelctionProduct.doc(id).delete();
    } catch (e) {
      if (kDebugMode) {
        print('errore update this product : $e');
      }
    }
  }

Future<void> returnProduct(String id, int qty) async {
  await FirebaseFirestore.instance.runTransaction((transaction) async {
    final productRef =
        _firebaseConstatnt.colelctionProduct.doc(id);

    final snapshot = await transaction.get(productRef);

    if (!snapshot.exists) {
      throw Exception('Product not found');
    }

    final currentStock = snapshot['stock'] ?? 0;
    final newStock = currentStock + qty;

    transaction.update(productRef, {
      'stock': newStock,
    });
  });
}


}
