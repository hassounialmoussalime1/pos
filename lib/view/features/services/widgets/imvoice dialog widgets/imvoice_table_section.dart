import 'package:finsync/viewmodels/imvoice_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class InvoiceTable extends StatelessWidget {
  const InvoiceTable({super.key});

  @override
  Widget build(BuildContext context) {
    final invoiceVM = context.watch<InvoiceViewModel>();

    if (invoiceVM.items.isEmpty) {
      return const Center(
        child: Text(
          'Scan products to add them',
          style: TextStyle(fontSize: 16),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tableWidth = constraints.maxWidth * 0.9; // 90% من عرض الـDialog
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: tableWidth,
              child: DataTable(
                headingRowHeight: 50,
                dataRowHeight: 55,
                horizontalMargin: 12,
                columnSpacing: 24,
                headingTextStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                dataTextStyle: const TextStyle(fontSize: 14),
                border: TableBorder.all(color: Colors.grey.shade300),
                columns: const [
                  DataColumn(label: Text('Product')),
                  DataColumn(label: Text('Price')),
                  DataColumn(label: Text('Qty')),
                  DataColumn(label: Text('Total')),
                  DataColumn(label: Text('Action')),
                ],
                rows: invoiceVM.items
                    .map(
                      (item) => DataRow(
                        cells: [
                          DataCell(Text(item.namepr)),
                          DataCell(
                            Text('\$${item.priceOfOne.toStringAsFixed(2)}'),
                          ),
                          DataCell(
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove_circle_outline),
                                  onPressed: () =>
                                      invoiceVM.decreaseQty(item.productId),
                                  iconSize: 18,
                                ),
                                Text(item.qty.toString()),
                                IconButton(
                                  icon: const Icon(Icons.add_circle_outline),
                                  onPressed: () =>
                                      invoiceVM.increaseQty(item.productId),
                                  iconSize: 18,
                                ),
                              ],
                            ),
                          ),
                          DataCell(Text('\$${item.total.toStringAsFixed(2)}')),
                          DataCell(
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () =>
                                  invoiceVM.removeProduct(item.productId),
                            ),
                          ),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ),
          );
        },
      ),
    );
  }
}
