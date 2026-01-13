import 'package:finsync/core/constatnt/app_colors.dart';
import 'package:finsync/core/hundels/handel_Date_now.dart';
import 'package:finsync/data/models/invoice_model.dart';
import 'package:finsync/view/widgets/confirmation_dialog.dart';
import 'package:finsync/view/widgets/vertical_space.dart';
import 'package:finsync/viewmodels/imvoice_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ReturnInvoiceDialog extends StatefulWidget {
  final InvoiceModel invoice;
  const ReturnInvoiceDialog({super.key, required this.invoice});

  @override
  State<ReturnInvoiceDialog> createState() => _ReturnInvoiceDialogState();
}

class _ReturnInvoiceDialogState extends State<ReturnInvoiceDialog> {
  final TextEditingController TXNB = TextEditingController();

  @override
  void initState() {
    TXNB.text = 'invoice NB:${widget.invoice.invNbr}';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final invoiceMV = Provider.of<InvoiceViewModel>(context);
    return Dialog(
      backgroundColor: Colors.white,
      child: Container(
        padding: const EdgeInsets.all(20),
        width: 800,
        height: 600,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _customHeader(widget.invoice),
            const SizedBox(height: 16),
            TextFormField(
              controller: TXNB,

              decoration: InputDecoration(
                hintText: 'Invoice NB',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.primary),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.primary),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _customTable(widget.invoice),
            Spacer(),
            _customFooter(context, invoiceMV, widget.invoice),
          ],
        ),
      ),
    );
  }
}

Widget _customLabel(String title, String value) {
  return Row(
    children: [
      Text(
        title,
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
      Text(': $value', style: TextStyle(color: Colors.black, fontSize: 12)),
    ],
  );
}

Widget _customHeader(InvoiceModel invoice) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Return Invoice',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          VerticalSpace(height: 2),
          _customLabel('Branche', 'mnyeh'),
          VerticalSpace(height: 2),
          _customLabel('Cashier', 'hsein msalam'),
        ],
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _customLabel(
            'Date',
            '${invoice.date.day}/${invoice.date.month}/${invoice.date.year}',
          ),
          VerticalSpace(height: 5),
          _customLabel('At', handleTime(invoice.date)),
          VerticalSpace(height: 5),
          _customLabel('Customer', invoice.customerName),
          VerticalSpace(height: 5),
          _customLabel(
            'Totale Ammount',
            '${invoice.total.toStringAsFixed(2)}\$',
          ),
        ],
      ),
    ],
  );
}

Widget _customTable(InvoiceModel invoice) {
  return SingleChildScrollView(
    child: Center(
      child: DataTable(
        headingRowHeight: 50,
        // ignore: deprecated_member_use
        dataRowHeight: 55,
        horizontalMargin: 12,
        columnSpacing: 24,
        headingTextStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
        dataTextStyle: const TextStyle(fontSize: 14),
        border: TableBorder.all(color: Colors.grey.shade300),
        columns: [
          DataColumn(label: Text('Product')),
          DataColumn(label: Text('Price')),
          DataColumn(label: Text('Qty')),
          DataColumn(label: Text('Total')),
        ],
        rows: invoice.items
            .map(
              (item) => DataRow(
                cells: [
                  DataCell(Text(item.namepr)),
                  DataCell(Text(item.priceOfOne.toStringAsFixed(2))),
                  DataCell(Text(item.qty.toString())),
                  DataCell(
                    Text((item.qty * item.priceOfOne).toStringAsFixed(2)),
                  ),
                ],
              ),
            )
            .toList(),
      ),
    ),
  );
}

// ignore: non_constant_identifier_names
Widget _customFooter(
  BuildContext context,
  InvoiceViewModel invoiceMV,
  InvoiceModel invId,
) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel', style: TextStyle(color: AppColors.primary)),
      ),
      const SizedBox(width: 10),
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        ),
        onPressed: () {
          showDialog(
            context: context,
            builder: (dialogContext) => ConfirmationDialog(
              title: 'Return Invoice',
              onConfirm: () async {
                bool success = await invoiceMV.returnInvoice(invId.id, invId);

                if (!dialogContext.mounted) return;

                if (success) {
                  Navigator.of(dialogContext).pop(); // close confirmation
                  Navigator.of(context).pop(); // close return dialog
                }
              },
            ),
          );
        },
        child: const Text(
          'Return Invoice',
          style: TextStyle(color: Colors.white),
        ),
      ),
    ],
  );
}
