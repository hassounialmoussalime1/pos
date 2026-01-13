import 'package:finsync/core/constatnt/app_colors.dart';
import 'package:finsync/data/models/offer_model.dart';
import 'package:finsync/view/features/product/widgets/add_offer_dialog.dart';
import 'package:finsync/view/features/product/widgets/custom_actions.dart';
import 'package:finsync/view/widgets/custom_card.dart';
import 'package:finsync/view/widgets/custom_search.dart';
import 'package:finsync/view/widgets/vertical_space.dart';
import 'package:finsync/viewmodels/offer_viewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OfferSection extends StatefulWidget {
  const OfferSection({super.key});

  @override
  State<OfferSection> createState() => _OfferSectionState();
}

class _OfferSectionState extends State<OfferSection> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OfferViewmodel>().getOffer();
    });
  }

  @override
  Widget build(BuildContext context) {
    final offerVm = context.watch<OfferViewmodel>();

    return SingleChildScrollView(
      child: Container(
        color: Colors.grey[100],
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            CustomSearch(
              onChanged: (e) {
                // productMV.search(e);
              },
            ),
            VerticalSpace(height: 10),
            CustomActions(
              nameActionOne: 'Add Offer',
              functionActionOne: () async {
                final added = await showDialog<bool>(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) => const AddOfferDialog(isEdit: false),
                );
                if (added == true) offerVm.getOffer();
              },
              nameActionTwo: 'Filter',
              functionActionTwo: () {},
            ),
            VerticalSpace(height: 10),
            offerVm.isLoading
                ? Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  )
                : Column(
                    children: [
                      _stats(offerVm),
                      const VerticalSpace(height: 30),
                      _productsTable(offerVm),
                    ],
                  ),
          ],
        ),
      ),
    );
  }

  // ================= ACTIONS =================

  Widget _stats(OfferViewmodel offerVM) {
    return Row(
      children: [
        CustomCard(
          title: 'Total products',
          value: offerVM.offers.length.toString(),
          color: AppColors.primary,
        ),
        const SizedBox(width: 20),
        CustomCard(
          title: 'available',
          value: offerVM.offers
              .where((p) =>p.isAvailable)
              .length
              .toString(),
          color: AppColors.secondary,
        ),
        const SizedBox(width: 20),
        CustomCard(
          title: 'not availablle',
          value: offerVM.filtredOffers
              .where((p) => !p.isAvailable)
              .length
              .toString(),
          color: Colors.red,
        ),
      ],
    );
  }

  // ================= TABLE =================
  Widget _productsTable(OfferViewmodel offerVM) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFEAEAEA)),
          ),
          child: offerVM.filtredOffers.isEmpty
              ? SizedBox(
                  height: 200,
                  child: Center(
                    child: Text(
                      'no offers',
                      style: TextStyle(color: AppColors.primary, fontSize: 15),
                    ),
                  ),
                )
              : SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 900),
                    child: DataTable(
                      columnSpacing: 40,
                      headingRowHeight: 50,
                      // ignore: deprecated_member_use
                      dataRowHeight: 55,
                      columns: [
                        _col('offer name'),
                        _col('Barcode'),
                        _col('Price'),
                        _col('Products'),
                        _col('Status'),
                        _col('Actions'),
                      ],
                      rows: offerVM.filtredOffers.map(_row).toList(),
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  // ================= HELPERS =================
  DataColumn _col(String title) => DataColumn(
    label: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
  );

  // ignore: strict_top_level_inference
  DataRow _row(OfferModel p) {
    bool inStock = p.isAvailable;
    return DataRow(
      cells: [
        DataCell(Text(p.offerName)),
        DataCell(
          Row(
            children: [
              const Icon(Icons.qr_code, size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Text('111111'.toString()),
            ],
          ),
        ),
        DataCell(Text('${p.price}\$')),
        DataCell(Text(p.items.map((e) => e.nameItem).toList().join())),
        DataCell(_statusChip(inStock)),
        DataCell(_actionsCell(p)),
      ],
    );
  }

  Widget _statusChip(bool inStock) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: inStock
            // ignore: deprecated_member_use
            ? AppColors.primary.withOpacity(0.15)
            // ignore: deprecated_member_use
            : Colors.red.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        inStock ? 'Available' : 'not Available',
        style: TextStyle(
          color: inStock ? AppColors.primary : Colors.red,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _actionsCell(OfferModel p) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.edit, size: 18),
          onPressed: () async {
            // await showDialog<bool>(
            //   context: context,
            //   barrierDismissible: false,
            //   builder: (_) => AddProductDialog(isEdit: true, product: p),
            // );
          },
        ),
        IconButton(
          icon: const Icon(Icons.delete, size: 18),
          color: Colors.red,
          onPressed: () {
          //   showDialog(
          //     context: context,
          //     barrierDismissible: false,
          //     builder: (_) => DeleteProductDialog(id: p.id, name: p.name),
          //   );
          },
        ),
      ],
    );
  }
}
