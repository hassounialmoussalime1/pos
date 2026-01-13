import 'package:finsync/core/constatnt/app_colors.dart';
import 'package:finsync/data/models/product_model.dart';
import 'package:finsync/viewmodels/product_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddProductDialog extends StatefulWidget {
  final bool isEdit;
  final ProductModel? product;
  const AddProductDialog({super.key, required this.isEdit, this.product});

  @override
  State<AddProductDialog> createState() => _AddProductDialogState();
}

class _AddProductDialogState extends State<AddProductDialog> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController barcodeController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController qtyController = TextEditingController();
  final TextEditingController cost = TextEditingController();

  @override
  void initState() {
    if (widget.isEdit) {
      final pr = widget.product;
      nameController.text = pr!.name;
      barcodeController.text = pr.barcode.toString();
      priceController.text = pr.price.toString();
      qtyController.text = pr.stock.toString();
      cost.text = pr.cost.toString();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final productVM = Provider.of<ProductViewmodel>(context);
    final bool isEdiding = widget.isEdit;
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      backgroundColor: Colors.white,
      child: SizedBox(
        width: 420,
        child: productVM.isLoading
            ? Center(child: CircularProgressIndicator(color: AppColors.primary))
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
                        isEdiding ? 'Edit product' : 'Add new product',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),

                      const SizedBox(height: 20),

                      _inputField(
                        label: 'Product name',
                        controller: nameController,
                      ),

                      const SizedBox(height: 12),

                      _inputField(
                        label: 'Barcode',
                        controller: barcodeController,
                        suffixIcon: Icons.qr_code_scanner,
                        onSuffixTap: () {},
                      ),

                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(
                            child: _inputField(
                              label: 'Price',
                              controller: priceController,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _inputField(
                              label: 'cost',
                              controller: cost,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      _inputField(label: 'quantiti', controller: qtyController),
                      const SizedBox(height: 24),

                      // ===== Actions =====
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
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
                                if (!isEdiding) {
                                  productVM.addProduct(
                                    nameController.text,
                                    double.parse(priceController.text),
                                    double.parse(cost.text),
                                    double.parse(qtyController.text),
                                    int.parse(barcodeController.text),
                                  );
                                } else {
                                  productVM.editProduct(
                                    nameController.text,
                                    double.parse(priceController.text),
                                    double.parse(cost.text),
                                    double.parse(qtyController.text),
                                    int.parse(barcodeController.text),
                                    widget.product!.id,
                                  );
                                }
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
    );
  }
}

Widget _inputField({
  required String label,
  required TextEditingController controller,
  TextInputType keyboardType = TextInputType.text,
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
      TextFormField(
        controller: controller,
        keyboardType: keyboardType,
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
    ],
  );
}
