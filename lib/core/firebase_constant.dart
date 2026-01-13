import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseConstant {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  CollectionReference<Object?> get colelctionProduct =>
      firestore.collection('products');
  CollectionReference<Object?> get colelctionInvoices =>
      firestore.collection('invoices');
  CollectionReference<Object?> get colelctionAccounting =>
      firestore.collection('Accounting');
  CollectionReference<Object?> get collectionOffers =>
      firestore.collection('offers');
}
