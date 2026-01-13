import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'package:finsync/core/constatnt/app_colors.dart';
import 'package:finsync/core/hundels/handel_Date_now.dart';
import 'package:finsync/core/invoice_export_pdf.dart';
import 'package:finsync/core/print_invoice_pdf.dart';
import 'package:finsync/view/widgets/custom_search.dart';
import 'package:finsync/view/features/services/widgets/custom_top_bar.dart';
import 'package:finsync/view/features/services/widgets/imvoice_dialog.dart';
import 'package:finsync/view/features/services/widgets/return_invoice_dialog.dart';
import 'package:finsync/viewmodels/imvoice_viewmodel.dart';
import 'package:finsync/viewmodels/product_viewmodel.dart';

class ServicesSection extends StatefulWidget {
  const ServicesSection({super.key});

  @override
  State<ServicesSection> createState() => _ServicesSectionState();
}

class _ServicesSectionState extends State<ServicesSection> {
  @override
  void initState() {
    super.initState();
    // 🔥 Call after first frame to avoid notifyListeners() during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductViewmodel>(context, listen: false).getProducts();
      Provider.of<InvoiceViewModel>(context, listen: false).getInvoice();
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final invoiceVM = Provider.of<InvoiceViewModel>(context);

    return Container(
      color: Colors.grey[100],
      child: Column(
        children: [
          const CustomTopBar(
            title: 'Services',
            subtitle: 'Manage invoices & transactions',
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ================= Actions =================
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (_) => const ImvoiceDialog(),
                              );
                            },
                            child: _customButton(
                              'New Invoice',
                              Icons.add,
                              AppColors.primary,
                              false,
                            ),
                          ),
                          const SizedBox(width: 10),
                          InkWell(
                            onTap: () {
                              // هنا ممكن تضيف return invoice dialog
                            },
                            child: _customButton(
                              'Invoice Returned',
                              Icons.undo,
                              AppColors.primary,
                              false,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          _customButton(
                            'Filter',
                            Icons.filter_alt,
                            Colors.grey,
                            true,
                          ),
                          const SizedBox(width: 10),
                          InkWell(
                            onTap: () async {
                              // Export الفواتير الموجودة في الفلتر فقط
                              await InvoiceExportService.exportDailyInvoicesPDF(
                                invoices: invoiceVM.filtredInvoice,
                                date: DateTime.now(),
                                sellerName: 'Cashier Hsein',
                              );
                            },
                            child: _customButton(
                              'Export Filtered',
                              Icons.download,
                              Colors.grey,
                              true,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  invoiceVM.isloading
                      ? Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                          ),
                        )
                      : Column(
                          children: [
                            // ================= Stats =================
                            Wrap(
                              spacing: 20,
                              runSpacing: 20,
                              children: [
                                _customCard(
                                  'Total Sales',
                                  '\$${invoiceVM.totalSales.toStringAsFixed(2)}',
                                  screenWidth,
                                ),
                                _customCard(
                                  'Total invoice',
                                  '${invoiceVM.totaleDalyInvoice}',
                                  screenWidth,
                                ),
                                _customCard(
                                  'Invoice returns',
                                  '${invoiceVM.invoiceReturns}',
                                  screenWidth,
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            // ================= Search =================
                            CustomSearch(
                              onChanged: (e) {
                                invoiceVM.search(e);
                              },
                            ),
                            const SizedBox(height: 20),
                            // ================= Table =================
                            _transactionsTable(invoiceVM, context, screenWidth),
                          ],
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= Buttons =================
Widget _customButton(
  String title,
  IconData icon,
  Color color,
  bool withoutColor,
) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(6),
      border: withoutColor ? null : Border.all(color: color),
    ),
    child: Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 6),
        Text(title, style: TextStyle(fontSize: 14, color: color)),
      ],
    ),
  );
}

// ================= Stats Card =================
Widget _customCard(String title, String value, double screenWidth) {
  return Container(
    width: screenWidth < 900 ? double.infinity : screenWidth / 4.2,
    height: 100,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: const Color(0xFFEAEAEA)),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 14)),
        Text(
          value,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColors.secondary,
          ),
        ),
      ],
    ),
  );
}

// ================= Transactions Table =================
Widget _transactionsTable(
  InvoiceViewModel invoiceVM,
  BuildContext context,
  double screenWidth,
) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: const Color(0xFFEAEAEA)),
    ),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 1100),
        child: DataTable(
          columnSpacing: 30,
          headingRowHeight: 50,
          dataRowHeight: 75,
          headingTextStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          columns: const [
            DataColumn(label: Text('Transaction ID')),
            DataColumn(label: Text('Date & Time')),
            DataColumn(label: Text('Customer')),
            DataColumn(label: Text('Items')),
            DataColumn(label: Text('Amount')),
            DataColumn(label: Text('Payment')),
            DataColumn(label: Text('Status')),
            DataColumn(label: Text('QR Code')),
            DataColumn(label: Text('Actions')),
          ],
          rows: invoiceVM.filtredInvoice.map((tx) {
            return DataRow(
              cells: [
                DataCell(Text(tx.invNbr)),
                DataCell(
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${tx.date.day}-${tx.date.month}-${tx.date.year}'),
                      Text(
                        handleTime(tx.date),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                DataCell(Text(tx.customerName)),
                DataCell(Text(tx.items.length.toString())),
                DataCell(Text(tx.total.toStringAsFixed(2))),
                DataCell(Text('Cash')), // Dynamic payment method if needed
                DataCell(_statusChip(tx.isReturned ? 'Returned' : 'Completed')),
                DataCell(
                  SizedBox(
                    width: 50,
                    height: 50,
                    child: QrImageView(
                      data: tx.invNbr, // ممكن تستخدم أي بيانات للفاتورة
                      version: QrVersions.auto,
                    ),
                  ),
                ),
                DataCell(
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.restore, size: 18),
                        tooltip: tx.isReturned
                            ? 'Already Returned'
                            : 'Return Invoice',
                        onPressed: tx.isReturned
                            ? null
                            : () {
                                showDialog(
                                  context: context,
                                  builder: (_) =>
                                      ReturnInvoiceDialog(invoice: tx),
                                );
                              },
                      ),
                      IconButton(
                        icon: const Icon(Icons.print, size: 18),
                        onPressed: () async {
                          await PrintInvoicePdf.exportThermalInvoiceWithQR(
                            invoice: tx,
                            sellerName: 'Cashier Hsein',
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    ),
  );
}

// ================= Status Chip =================
Widget _statusChip(String status) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: status == 'Completed'
          ? AppColors.primary.withOpacity(0.12)
          : Colors.red.withOpacity(0.12),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      status,
      style: TextStyle(
        color: status == 'Completed' ? AppColors.primary : Colors.red,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
