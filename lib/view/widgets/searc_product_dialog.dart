import 'package:finsync/core/constatnt/app_colors.dart';
import 'package:finsync/data/models/offer_model.dart';
import 'package:finsync/viewmodels/offer_viewModel.dart';
import 'package:finsync/viewmodels/product_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductSearchDialogUI extends StatelessWidget {
  const ProductSearchDialogUI({super.key});

  @override
  Widget build(BuildContext context) {
    final productMv = Provider.of<ProductViewmodel>(context);
    final offerVm = Provider.of<OfferViewmodel>(context);
    return Dialog(
      insetPadding: const EdgeInsets.all(40),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      backgroundColor: Colors.white,
      child: SizedBox(
        width: 700,
        height: 500,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                onChanged: (value) {
                  productMv.search(value);
                },
                decoration: InputDecoration(
                  hintText: 'Search product...',

                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: AppColors.primary),
                  ),
                ),
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView.separated(
                itemCount: productMv.filtredProducts.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, index) {
                  return ListTile(
                    title: Text(productMv.filtredProducts[index].name),
                    trailing: Text(
                      '${productMv.filtredProducts[index].price}\$',
                    ),
                    onTap: () {
                      offerVm.addItem(
                        OfferItem(
                          nameItem: productMv.filtredProducts[index].name,
                          itemId: productMv.filtredProducts[index].id,
                          qty: 1,
                        ),
                      );
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
