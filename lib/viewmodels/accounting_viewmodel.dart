import 'package:finsync/data/models/accounting_entries_model.dart';
import 'package:finsync/data/services/accounting_service.dart';
import 'package:flutter/foundation.dart';

class AccountingViewmodel extends ChangeNotifier {
  final _service = AccountingService();
  // add Accounting_entries
  Future<void> addAccountingEntries(
    AccountingEntriesType type,
    String payementMethode,
    String invoiceId,
    String note,
    double amount,
  ) async {
    AccountingEntriesModel accTransiction = AccountingEntriesModel(
      id: '',
      type: type,
      payementMethode: payementMethode,
      invoiceId: invoiceId,
      note: note,
      amount: amount,
      createAt: DateTime.now(),
    );
    await _service.addAccountingEntrie(accTransiction);
    notifyListeners();
  }
}
