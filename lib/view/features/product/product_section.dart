import 'package:finsync/core/constatnt/app_colors.dart';
import 'package:finsync/data/models/product_model.dart';
import 'package:finsync/view/features/product/widgets/custom_actions.dart';
import 'package:finsync/view/widgets/custom_card.dart';
import 'package:finsync/view/widgets/custom_search.dart';
import 'package:finsync/view/widgets/vertical_space.dart';
import 'package:finsync/view/features/product/widgets/add_product_dialog.dart';
import 'package:finsync/view/features/product/widgets/delete_product_dialog.dart';
import 'package:finsync/viewmodels/product_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductSection extends StatefulWidget {
  const ProductSection({super.key});

  @override
  State<ProductSection> createState() => _ProductSectionState();
}

class _ProductSectionState extends State<ProductSection> {
  bool showCost = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductViewmodel>().getProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final productMV = context.watch<ProductViewmodel>();

    return SingleChildScrollView(
      child: Container(
        color: Colors.grey[100],
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            CustomSearch(
              onChanged: (e) {
                productMV.search(e);
              },
            ),
            VerticalSpace(height: 10),
            CustomActions(
              nameActionOne: 'Add product',
              functionActionOne: () async {
                final added = await showDialog<bool>(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) => const AddProductDialog(isEdit: false),
                );
                if (added == true) productMV.getProducts();
              },
              nameActionTwo: 'Filter',
              functionActionTwo: () {},
            ),
            VerticalSpace(height: 10),
            productMV.isLoading
                ? Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  )
                : Column(
                    children: [
                      _stats(productMV),
                      const VerticalSpace(height: 30),
                      _productsTable(productMV),
                    ],
                  ),
          ],
        ),
      ),
    );
  }

  // ================= ACTIONS =================

  Widget _stats(ProductViewmodel productMV) {
    return Row(
      children: [
        CustomCard(
          title: 'Total products',
          value: productMV.filtredProducts.length.toString(),
          color: AppColors.primary,
        ),
        const SizedBox(width: 20),
        CustomCard(
          title: 'In stock',
          value: productMV.filtredProducts
              .where((p) => p.stock > 0)
              .length
              .toString(),
          color: AppColors.secondary,
        ),
        const SizedBox(width: 20),
        CustomCard(
          title: 'Out of stock',
          value: productMV.filtredProducts
              .where((p) => p.stock == 0)
              .length
              .toString(),
          color: Colors.red,
        ),
      ],
    );
  }

  // ================= TABLE =================
  Widget _productsTable(ProductViewmodel productMV) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFEAEAEA)),
          ),
          child: productMV.filtredProducts.isEmpty
              ? SizedBox(
                  height: 200,
                  child: Center(
                    child: Text(
                      'no products',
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
                        _col('Product name'),
                        _col('Barcode'),
                        _col('Price'),
                        _col('Quantity'),
                        _col('Status'),
                        if (showCost) _col('Cost'),
                        _col('Actions'),
                      ],
                      rows: productMV.filtredProducts.map(_row).toList(),
                    ),
                  ),
                ),
        ),

        // ===== 20x20 Toggle =====
        Positioned(
          top: 8,
          left: 8,
          child: InkWell(
            onTap: () => setState(() => showCost = !showCost),
            borderRadius: BorderRadius.circular(4),
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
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
  DataRow _row(p) {
    final inStock = p.stock > 0;

    return DataRow(
      cells: [
        DataCell(Text(p.name)),
        DataCell(
          Row(
            children: [
              const Icon(Icons.qr_code, size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Text(p.barcode.toString()),
            ],
          ),
        ),
        DataCell(Text('${p.price}\$')),
        DataCell(Text(p.stock.toString())),
        DataCell(_statusChip(inStock)),
        if (showCost) DataCell(Text('${p.cost}\$')),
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
        inStock ? 'In stock' : 'Out of stock',
        style: TextStyle(
          color: inStock ? AppColors.primary : Colors.red,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _actionsCell(ProductModel p) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.edit, size: 18),
          onPressed: () async {
            await showDialog<bool>(
              context: context,
              barrierDismissible: false,
              builder: (_) => AddProductDialog(isEdit: true, product: p),
            );
          },
        ),
        IconButton(
          icon: const Icon(Icons.delete, size: 18),
          color: Colors.red,
          onPressed: () {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => DeleteProductDialog(id: p.id, name: p.name),
            );
          },
        ),
      ],
    );
  }
}
