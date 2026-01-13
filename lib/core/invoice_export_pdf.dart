import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:intl/intl.dart';
import '../data/models/invoice_model.dart';

class InvoiceExportService {
  static Future<void> exportDailyInvoicesPDF({
    required List<InvoiceModel> invoices,
    required DateTime date,
    required String sellerName,
  }) async {
    final pdf = pw.Document();

    final formatter = DateFormat('yyyy-MM-dd');
    final totalSales = invoices
        .where((inv) => !inv.isReturned)
        .fold<double>(0, (sum, inv) => sum + inv.total);
    final totalSalesreturned = invoices
        .where((inv) => inv.isReturned)
        .fold<double>(0, (sum, inv) => sum + inv.total);
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Text(
            'Daily Sales Report',
            style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.Text('Seller: $sellerName'),
          pw.Text('Date: ${formatter.format(date)}'),
          pw.Divider(),
          pw.SizedBox(height: 8),
          pw.Text(
            'seler invoices:',
            style: pw.TextStyle(fontSize: 15, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 10),

          /// جدول الفواتير
          pw.Table.fromTextArray(
            headers: ['Invoice NB', 'Customer', 'Items', 'Total'],
            data: invoices.where((inv) => !inv.isReturned).map((inv) {
              return [
                inv.invNbr,
                inv.customerName,
                inv.items.length.toString(),
                inv.total.toStringAsFixed(2),
              ];
            }).toList(),
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            cellAlignment: pw.Alignment.centerLeft,
          ),

          pw.SizedBox(height: 20),
          pw.Divider(),

          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text(
              'Total Sales: ${totalSales.toStringAsFixed(2)}',
              style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.Text(
            'returned  invoices:',
            style: pw.TextStyle(fontSize: 15, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 10),

          /// جدول الفواتير
          pw.Table.fromTextArray(
            headers: ['Invoice NB', 'Customer', 'Items', 'Total'],
            data: invoices.where((inv) => inv.isReturned).map((inv) {
              return [
                inv.invNbr,
                inv.customerName,
                inv.items.length.toString(),
                inv.total.toStringAsFixed(2),
              ];
            }).toList(),
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            cellAlignment: pw.Alignment.centerLeft,
          ),

          pw.SizedBox(height: 20),
          pw.Divider(),

          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text(
              'Total Sales: ${totalSalesreturned.toStringAsFixed(2)}',
              style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
            ),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }
}
