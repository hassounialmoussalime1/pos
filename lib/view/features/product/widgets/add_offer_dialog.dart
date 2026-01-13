import 'package:finsync/core/constatnt/app_colors.dart';
import 'package:finsync/data/models/offer_model.dart';
import 'package:finsync/view/widgets/searc_product_dialog.dart';
import 'package:finsync/viewmodels/offer_viewModel.dart';
import 'package:finsync/viewmodels/product_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddOfferDialog extends StatefulWidget {
  final bool isEdit;
  final OfferModel? offer;
  const AddOfferDialog({super.key, required this.isEdit, this.offer});

  @override
  State<AddOfferDialog> createState() => _AddOfferDialogState();
}

class _AddOfferDialogState extends State<AddOfferDialog> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController barcodeController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  // final TextEditingController qtyController = TextEditingController();
  // final TextEditingController cost = TextEditingController();

  @override
  void initState() {
    if (widget.isEdit) {
      final pr = widget.offer;
      nameController.text = pr!.offerName;
      // barcodeController.text = pr.barcode.toString();
      priceController.text = pr.price.toString();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final productVM = Provider.of<ProductViewmodel>(context);
    final offerVM = Provider.of<OfferViewmodel>(context);
    final bool isEdiding = widget.isEdit;
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      backgroundColor: Colors.white,
      child: SingleChildScrollView(
        child: SizedBox(
          width: 420,
          child: productVM.isLoading
              ? Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                )
              : Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ===== Title =====
                        Text(
                          isEdiding ? 'Edit offer' : 'Add new offer',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),

                        // const SizedBox(height: 12),

                        // _inputField(
                        //   label: 'Barcode',
                        //   controller: barcodeController,
                        //   suffixIcon: Icons.qr_code_scanner,
                        //   onSuffixTap: () {},
                        // ),
                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Expanded(
                              child: _inputField(
                                label: 'offer name',
                                controller: nameController,
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: _inputField(
                                label: 'offer Price',
                                controller: priceController,
                                keyboardType: TextInputType.number,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _inputField(
                          label: 'offer Detail',
                          controller: nameController,
                          line: 3,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'items',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            InkWell(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (_) => ProductSearchDialogUI(),
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  'new product',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                        // _inputField(label: 'quantiti', controller: qtyController),
                        // const SizedBox(height: 24),
                        const SizedBox(height: 12),
                        _productsTable(offerVM),
                        const SizedBox(height: 12),
                        // ===== Actions =====
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () {
                                offerVM.items.clear();
                                Navigator.pop(context);
                              },
                              child: const Text(
                                'Cancel',
                                style: TextStyle(color: AppColors.primary),
                              ),
                            ),
                            const SizedBox(width: 10),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 12,
                                ),
                              ),
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  offerVM.addOffer(
                                    nameController.text,
                                    nameController.text,
                                    double.parse(priceController.text),
                                  );
                                  Navigator.pop(context);
                                }
                              },
                              child: Text(
                                isEdiding ? 'update' : 'add',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

Widget _inputField({
  required String label,
  required TextEditingController controller,
  TextInputType keyboardType = TextInputType.text,
  int line = 1,
  IconData? suffixIcon,
  VoidCallback? onSuffixTap,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: AppColors.primary,
        ),
      ),
      const SizedBox(height: 6),
      SizedBox(
        height: 40,
        child: TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          minLines: line,
          maxLines: line,
          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
          decoration: InputDecoration(
            hintText: label,
            suffixIcon: suffixIcon != null
                ? IconButton(icon: Icon(suffixIcon), onPressed: onSuffixTap)
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.primary),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.primary),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
        ),
      ),
    ],
  );
}

Widget _productsTable(OfferViewmodel offerVM) {
  return Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: const Color(0xFFEAEAEA)),
    ),
    child: offerVM.items.isEmpty
        ? SizedBox(
            height: 100,
            child: Center(
              child: Text(
                'no products',
                style: TextStyle(color: AppColors.primary, fontSize: 15),
              ),
            ),
          )
        : Container(
            alignment: Alignment.center,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 340),

              child: DataTable(
                columnSpacing: 40,
                headingRowHeight: 50,
                // ignore: deprecated_member_use
                dataRowHeight: 55,
                columns: [_col('Product name'), _col('Quantity')],
                rows: offerVM.items.map((item) => _row(item, offerVM)).toList(),
              ),
            ),
          ),
  );
}

// ================= HELPERS =================
DataColumn _col(String title) => DataColumn(
  label: Text(
    title,
    textAlign: TextAlign.center,
    style: const TextStyle(fontWeight: FontWeight.bold),
  ),
);

DataRow _row(OfferItem p, OfferViewmodel offerMV) {
  return DataRow(
    cells: [
      DataCell(Text(p.nameItem)),
      DataCell(
        Container(
          width: 100,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              InkWell(
                onTap: () {
                  offerMV.addItemQty(p.itemId);
                },
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary,
                  ),
                  width: 20,
                  height: 20,
                  alignment: Alignment.center,
                  child: Icon(Icons.add, color: Colors.white, size: 20),
                ),
              ),
              Text(
                p.qty.toString(),
                style: TextStyle(color: AppColors.primary),
              ),
              InkWell(
                onTap: () {
                  offerMV.miniceItemQty(p.itemId);
                },
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary,
                  ),
                  width: 20,
                  height: 20,
                  alignment: Alignment.center,
                  child: Icon(Icons.remove, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
