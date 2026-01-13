import 'package:finsync/view/widgets/show_top_message.dart';
import 'package:finsync/viewmodels/imvoice_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ImvoiceImputSection extends StatefulWidget {
  const ImvoiceImputSection({super.key});

  @override
  State<ImvoiceImputSection> createState() => _ImvoiceImputSectionState();
}

class _ImvoiceImputSectionState extends State<ImvoiceImputSection> {
  final TextEditingController customerController = TextEditingController();
  final TextEditingController barcodeController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final invoiceVM = context.read<InvoiceViewModel>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 220,
            height: 36,
            child: TextField(
              controller: customerController,
              onChanged: invoiceVM.setCustomerName,
              decoration: InputDecoration(
                hintText: 'Customer name',
                // isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.green.shade400),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: SizedBox(
              height: 36,
              child: TextField(
                controller: barcodeController,
                autofocus: true,
                onSubmitted: (value) {
                  if (value.isEmpty) return;

                  final success = invoiceVM.addProductByBarcode(value) ;

                  if (!success) {
                    showTopMessage(context, 'this product not found');
                  }

                  barcodeController.clear();
                },
                decoration: InputDecoration(
                  hintText: 'Scan barcode or product name',
                  prefixIcon: const Icon(Icons.qr_code_scanner, size: 20),
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.green.shade400),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
