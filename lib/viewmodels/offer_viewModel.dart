// ignore: file_names
import 'package:finsync/data/models/offer_model.dart';
import 'package:finsync/data/services/offer_service.dart';
import 'package:flutter/foundation.dart';

class OfferViewmodel extends ChangeNotifier {
  final OfferService _service = OfferService();
  List<OfferModel> offers = [];
  List<OfferModel> filtredOffers = [];
  List<OfferItem> items = [];
  bool isLoading = false;

  //add offer
  void addOffer(String offerName, String offerDetail, double price) {
    isLoading = true;
    OfferModel offer = OfferModel(
      id: '',
      offerName: offerName,
      offerDetail: offerDetail,
      items: items,
      price: price,
      isAvailable: true,
    );
    _service.addOffer(offer);
    isLoading = false;
    items.clear();
    notifyListeners();
  }

  //get offer
  void getOffer() async {
    isLoading = true;
    offers = await _service.getOffers();
    filtredOffers = offers;
    isLoading = false;
    notifyListeners();
  }

  //add product to Items
  void addItem(OfferItem item) {
    isLoading = true;
    items.add(item);
    isLoading = false;
    notifyListeners();
  }

  //delete product to Items
  void deleteItem(OfferItem item) {
    isLoading = true;
    items.remove(item);
    isLoading = false;
    notifyListeners();
  }

  void addItemQty(String id) {
    items.firstWhere((item) => item.itemId == id).qty += 1;
    notifyListeners();
  }

  void miniceItemQty(String id) {
    int ind = items.indexWhere((e) => e.itemId == id);
    if (items[ind].qty > 1) {
      items.firstWhere((item) => item.itemId == id).qty -= 1;
    } else {
      items.remove(items[ind]);
    }
    notifyListeners();
  }
}
