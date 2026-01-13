import 'package:finsync/core/hundels/handel_Date_now.dart';
import 'package:finsync/core/hundels/handel_imvoice_number.dart';
import 'package:finsync/viewmodels/imvoice_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class InvoiceHeader extends StatelessWidget {
  const InvoiceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final invoiceVM = context.watch<InvoiceViewModel>();
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Invoice #${handelInvoiceNumber(invoiceVM.getInvNb)}',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text('Cashier: Admin'),
              Text('Branche: Menyeh'),
              Text('Date: ${handleDateNow()}'),
            ],
          ),
        ],
      ),
    );
  }
}
