import 'package:finsync/core/firebase_constant.dart';
import 'package:finsync/data/models/offer_model.dart';
import 'package:flutter/foundation.dart';

class OfferService {
  final FirebaseConstant _db = FirebaseConstant();
  //add offer
  Future<void> addOffer(OfferModel offer) async {
    try {
      final refDoc = _db.collectionOffers.doc();
      final idDoc = refDoc.id;
      final offerToMap = offer.toMap();
      offerToMap['id'] = idDoc;
      await refDoc.set(offerToMap);
    } catch (e) {
      if (kDebugMode) {
        print('errore add offer');
      }
    }
  }

  //get offers
  Future<List<OfferModel>> getOffers() async {
    try {
      final docsref = await _db.collectionOffers.get();
      final docs = docsref.docs;
      return docs
          .map((doc) => OfferModel.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      if (kDebugMode) {
        print('errore get offers beacuse: $e');
      }
      return [];
    }
  }
}
