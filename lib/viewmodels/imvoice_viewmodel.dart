import 'package:collection/collection.dart';
import 'package:finsync/core/hundels/handel_imvoice_number.dart';
import 'package:finsync/data/models/offer_model.dart';
import 'package:finsync/viewmodels/offer_viewModel.dart';
import 'package:flutter/material.dart';
import 'package:finsync/data/models/imvoice_item_model.dart';
import 'package:finsync/data/models/invoice_model.dart';
import 'package:finsync/data/services/imvoice_service.dart';
import 'package:finsync/viewmodels/product_viewmodel.dart';
import '../data/models/product_model.dart';

class InvoiceViewModel extends ChangeNotifier {
  final InvoiceService _service;
  final ProductViewmodel products;
  final OfferViewmodel offers;
  bool isloading = false;
  List<InvoiceModel> invoices = [];
  List<InvoiceModel> filtredInvoice = [];
  InvoiceViewModel({
    required InvoiceService service,
    required this.products,
    required this.offers,
  }) : _service = service;
  int getInvNb = 0;
  String customerName = '';
  final List<InvoiceItem> items = [];

  void setCustomerName(String name) {
    customerName = name;
    notifyListeners();
  }

  // =========================
  void addProduct(ProductModel? product, OfferModel? offer) {
    late int index = -1;
    if (product != null) {
      items.indexWhere((i) => i.productId == product.id);
    } else {
      items.indexWhere((i) => i.offerId == offer!.id);
    }

    if (index != -1) {
      items[index].qty++;
    } else {
      if (offer != null) {
        items.add(
          InvoiceItem(
            productId: '',
            namepr: offer.offerName,
            priceOfOne: offer.price,
            offerId: offer.id,
          ),
        );
      } else {
        items.add(
          InvoiceItem(
            product: product,
            productId: product!.id,
            namepr: product.name,
            priceOfOne: product.price,
          ),
        );
      }
    }
    notifyListeners();
  }

  // =========================
  bool addProductByBarcode(String barcodeOrName) {
    final lower = barcodeOrName.toLowerCase();

    final product = products.products.firstWhereOrNull(
      (p) =>
          p.barcode.toString() == barcodeOrName ||
          p.name.toLowerCase() == lower,
    );

    if (product != null) {
      if (product.stock < 1) {
        return false;
      } else {
        addProduct(product, null);
      }
      return true;
    }

    final offer = offers.offers.firstWhereOrNull(
      (o) => o.offerName.toLowerCase() == lower,
    );

    if (offer != null) {
      addProduct(null, offer);
      return true;
    }

    return false;
  }

  // =========================
  void increaseQty(String productId) {
    final item = items.firstWhere((i) => i.productId == productId);
    item.qty++;
    notifyListeners();
  }

  void decreaseQty(String productId) {
    final item = items.firstWhere((i) => i.productId == productId);
    if (item.qty > 1) {
      item.qty--;
      notifyListeners();
    }
  }

  void removeProduct(String productId) {
    items.removeWhere((i) => i.productId == productId);
    notifyListeners();
  }

  // =========================
  void clearInvoice() {
    items.clear();
    customerName = '';
    notifyListeners();
  }

  // =========================
  Future<bool> addImvoiceToFirebase() async {
    if (items.isEmpty) return false;
    isloading = true;
    notifyListeners();
    final invoice = InvoiceModel(
      id: '',
      invNbr: handelInvoiceNumber(getInvNb),
      branchId: 'branch_1', // عدّلها حسب النظام
      userId: 'user_1', // عدّلها حسب المستخدم
      customerName: customerName,
      total: total,
      date: DateTime.now(),
      isReturned: false,
      items: items,
    );

    await _service.addInvoice(invoice);
    isloading = false;

    await getInvoice();
    clearInvoice();
    notifyListeners();
    return true;
  }

  //get invoices
  Future<void> getInvoice() async {
    isloading = true;
    invoices = await _service.getInvoices();
    filtredInvoice = invoices;
    isloading = false;
    getInvNB();
    notifyListeners();
  }

  //search
  void search(String query) {
    if (query.isEmpty) {
      filtredInvoice = invoices;
    } else {
      filtredInvoice = invoices
          .where(
            (e) =>
                e.invNbr.contains(query) ||
                e.customerName.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    }
    notifyListeners();
  }

  // adbanced filter
  void applyAdvancedFilter(Map<String, dynamic> filter) {
    filtredInvoice = invoices.where((i) {
      bool matches = true;
      if (filter['customer'] != null && filter['customer'] != '') {
        matches &= i.customerName.toLowerCase().contains(
          filter['customer'].toLowerCase(),
        );
      }
      if (filter['status'] != 'All') {
        matches &= filter['status'] == 'Returned'
            ? i.isReturned
            : !i.isReturned;
      }
      if (filter['fromDate'] != null) {
        matches &= i.date.isAfter(filter['fromDate']);
      }
      if (filter['toDate'] != null) {
        matches &= i.date.isBefore(filter['toDate']);
      }
      return matches;
    }).toList();
    notifyListeners();
  }

  //get invNB
  Future<void> getInvNB() async {
    getInvNb = await _service.getImvoiceCont();
    notifyListeners();
  }

  //return invoice
  Future<bool> returnInvoice(String invId, InvoiceModel invoice) async {
    try {
      isloading = true;
      notifyListeners();
      await _service.returnInvoice(invId, invoice);
      isloading = false;
      getInvoice();
      notifyListeners();
      return true;
    } catch (e) {
      isloading = false;
      notifyListeners();
      return false;
    }
  }

  double get subtotal => items.fold(0.0, (sum, item) => sum + item.total);
  double get totalSales => invoices
      .where((i) => !i.isReturned) // فقط المبيعات
      .fold(0.0, (sum, invoice) => sum + invoice.total);

  double get totalReturns => invoices
      .where((i) => i.isReturned)
      .fold(0.0, (sum, invoice) => sum + invoice.total);

  double get netSales => totalSales - totalReturns;

  int get invoiceReturns =>
      invoices.where((invoice) => invoice.isReturned).length;
  int get totaleDalyInvoice => invoices.length;
  double get total => subtotal;
}
