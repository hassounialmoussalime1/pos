import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:finsync/core/firebase_constant.dart';
import 'package:finsync/data/models/accounting_entries_model.dart';
import 'package:finsync/data/models/invoice_model.dart';
import 'package:finsync/data/services/accounting_service.dart';
import 'package:flutter/foundation.dart';

class InvoiceService {
  final _firebaseConstant = FirebaseConstant();
  final AccountingService _accounting = AccountingService();
  //add imvoice
  Future<void> addInvoice(InvoiceModel invoice) async {
    try {
      final docRef = _firebaseConstant.colelctionInvoices.doc();
      final String docId = docRef.id;

      final invoiceMap = invoice.toMap()..['id'] = docId;

      double safeDouble(double v) {
        if (v.isNaN || v.isInfinite) return 0.0;
        return v;
      }

      // ================= PRODUCT NORMAL (TRANSACTION) =================
      await FirebaseFirestore.instance.runTransaction((transaction) async {
        final Map<String, double> stockChanges = {};

        for (final item in invoice.items) {
          // منتجات عادية
          if (item.offerId == null || item.offerId!.isEmpty) {
            final productRef = _firebaseConstant.colelctionProduct.doc(
              item.productId,
            );

            final snap = await transaction.get(productRef);
            if (!snap.exists)
              throw Exception('Product ${item.productId} not found');

            final data = snap.data() as Map<String, dynamic>;
            final double currentStock = safeDouble(
              (data['stock'] ?? 0) as double,
            );

            stockChanges[item.productId] = safeDouble(
              (stockChanges[item.productId] ?? currentStock) -
                  item.qty.toDouble(),
            );
          }
        }

        // تحديث المنتجات العادية
        for (final e in stockChanges.entries) {
          final productRef = _firebaseConstant.colelctionProduct.doc(e.key);
          transaction.update(productRef, {
            'stock': e.value < 0 ? 0.0 : e.value,
          });
        }

        // حفظ الفاتورة داخل transaction
        transaction.set(docRef, invoiceMap);
      });

      // ================= OFFER PRODUCTS (BATCH WRITE) =================
      final batch = FirebaseFirestore.instance.batch();

      for (final item in invoice.items) {
        if (item.offerId == null || item.offerId!.isEmpty) continue;

        final offerSnap = await _firebaseConstant.collectionOffers
            .doc(item.offerId)
            .get();
        if (!offerSnap.exists)
          throw Exception('Offer ${item.offerId} not found');

        final offerData = offerSnap.data() as Map<String, dynamic>;
        final List offerItems = offerData['items'] ?? [];

        for (final raw in offerItems) {
          final String productId = raw['itemId'];
          final double offerQty = safeDouble((raw['qty'] as num).toDouble());
          final double qtyToRemove = safeDouble(offerQty * item.qty.toDouble());

          if (qtyToRemove <= 0) continue;

          final productRef = _firebaseConstant.colelctionProduct.doc(productId);
          final snap = await productRef.get();
          if (!snap.exists) throw Exception('Product $productId not found');

          final data = snap.data() as Map<String, dynamic>;
          final double currentStock = safeDouble(
            (data['stock'] ?? 0) as double,
          );

          final double newStock = (currentStock - qtyToRemove).clamp(
            0.0,
            double.infinity,
          );

          batch.update(productRef, {'stock': newStock});
        }
      }

      // تنفيذ كل تحديثات الـ offer دفعة واحدة
      await batch.commit();

      // ================= ACCOUNTING =================
      await _accounting.addAccountingEntrie(
        AccountingEntriesModel(
          id: '',
          type: AccountingEntriesType.income,
          payementMethode: 'cash',
          invoiceId: docId,
          note: 'add income',
          amount: invoice.total,
          createAt: DateTime.now(),
        ),
      );
    } catch (e, st) {
      debugPrint('❌ Error adding invoice');
      debugPrint('Error type: ${e.runtimeType}');
      debugPrint('Error: $e');
      debugPrint('Stacktrace:\n$st');
    }
  }

  //get invoice
  Future<List<InvoiceModel>> getInvoices() async {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));
    try {
      final docs = await _firebaseConstant.colelctionInvoices
          .where('date', isGreaterThanOrEqualTo: startOfDay.toIso8601String())
          .where('date', isLessThan: endOfDay.toIso8601String())
          .orderBy('date', descending: true)
          .get();
      return docs.docs
          .map(
            (doc) => InvoiceModel.fromMap(doc.data() as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      if (kDebugMode) {
        print('errore get invoice: $e');
      }
      return [];
    }
  }

  //get imvoice count
  Future<int> getImvoiceCont() async {
    try {
      final data = await _firebaseConstant.colelctionInvoices.get();
      return data.docs.length + 1;
    } catch (e) {
      return 0;
    }
  }

  //return invoice
  Future<void> returnInvoice(String idInvoice, InvoiceModel invoice) async {
    try {
      // تعليم الفاتورة كـ returned
      await _firebaseConstant.colelctionInvoices.doc(idInvoice).update({
        'isReturned': true,
      });

      double safeDouble(double v) {
        if (v.isNaN || v.isInfinite) return 0.0;
        return v;
      }

      // ================= RETURN PRODUCT NORMAL (TRANSACTION) =================
      await FirebaseFirestore.instance.runTransaction((transaction) async {
        final Map<String, double> stockChanges = {};

        for (var item in invoice.items) {
          // منتجات عادية
          if (item.offerId == null || item.offerId!.isEmpty) {
            final productRef = _firebaseConstant.colelctionProduct.doc(
              item.productId,
            );
            final snap = await transaction.get(productRef);
            if (!snap.exists)
              throw Exception('Product ${item.productId} not found');

            final data = snap.data() as Map<String, dynamic>;
            final double currentStock = safeDouble(
              (data['stock'] ?? 0) as double,
            );

            stockChanges[item.productId] = safeDouble(
              (stockChanges[item.productId] ?? currentStock) +
                  item.qty.toDouble(),
            );
          }
        }

        // تحديث stock المنتجات العادية
        for (final e in stockChanges.entries) {
          final productRef = _firebaseConstant.colelctionProduct.doc(e.key);
          transaction.update(productRef, {'stock': e.value});
        }
      });

      // ================= RETURN OFFER PRODUCTS (BATCH WRITE) =================
      final batch = FirebaseFirestore.instance.batch();

      for (final item in invoice.items) {
        if (item.offerId == null || item.offerId!.isEmpty) continue;

        final offerSnap = await _firebaseConstant.collectionOffers
            .doc(item.offerId)
            .get();
        if (!offerSnap.exists)
          throw Exception('Offer ${item.offerId} not found');

        final offerData = offerSnap.data() as Map<String, dynamic>;
        final List offerItems = offerData['items'] ?? [];

        for (final raw in offerItems) {
          final String productId = raw['itemId'];
          final double offerQty = safeDouble((raw['qty'] as num).toDouble());
          final double qtyToAdd = safeDouble(offerQty * item.qty.toDouble());

          if (qtyToAdd <= 0) continue;

          final productRef = _firebaseConstant.colelctionProduct.doc(productId);
          final snap = await productRef.get();
          if (!snap.exists) continue;

          final data = snap.data() as Map<String, dynamic>;
          final double currentStock = safeDouble(
            (data['stock'] ?? 0) as double,
          );

          final double newStock = currentStock + qtyToAdd;

          batch.update(productRef, {'stock': newStock});
        }
      }

      // تنفيذ كل تحديثات الـ offer دفعة واحدة
      await batch.commit();

      // ================= ACCOUNTING =================
      await _accounting.addAccountingEntrie(
        AccountingEntriesModel(
          id: '',
          type: AccountingEntriesType.refund,
          payementMethode: 'cash',
          invoiceId: idInvoice,
          note: 'add refunds',
          amount: invoice.total,
          createAt: DateTime.now(),
        ),
      );

      if (kDebugMode) print('Invoice returned successfully');
    } catch (e, st) {
      if (kDebugMode) {
        print('Invoice not returned: $e');
        print('Stacktrace: $st');
      }
    }
  }
}
