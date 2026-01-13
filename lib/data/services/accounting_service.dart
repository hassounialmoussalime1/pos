import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:finsync/core/firebase_constant.dart';
import 'package:finsync/data/models/accounting_entries_model.dart';
import 'package:flutter/foundation.dart';

class AccountingService {
  final _firebaseConstatnt = FirebaseConstant();
  //add income
  Future<void> addAccountingEntrie(
    AccountingEntriesModel accountingEntrie,
  ) async {
    try {
      final DocumentReference docRef = _firebaseConstatnt.colelctionAccounting
          .doc();
      final id = docRef.id;
      final billToMap = accountingEntrie.toMap();
      billToMap['id'] = id;
      await docRef.set(billToMap);
    } catch (e) {
      if (kDebugMode) {
        print('Error adding accounting entry: $e');
      }
    }
  }
}
