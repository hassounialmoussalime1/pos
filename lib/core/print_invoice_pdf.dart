import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:intl/intl.dart';
import '../data/models/invoice_model.dart';

class PrintInvoicePdf {
  static Future<void> exportThermalInvoiceWithQR({
    required InvoiceModel invoice,
    required String sellerName,
  }) async {
    final pdf = pw.Document();
    final formatter = DateFormat('yyyy-MM-dd HH:mm');

    final pageWidth = 58 * PdfPageFormat.mm; // 58mm
    final pageHeight = PdfPageFormat.a4.height;

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat(pageWidth, pageHeight, marginAll: 5 * PdfPageFormat.mm),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // ===== Header =====
              pw.Center(
                child: pw.Text(
                  'ZAKARIA FOR GENERAL TRADING',
                  style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
                ),
              ),
              pw.SizedBox(height: 2),
              pw.Divider(),

              // ===== Invoice Info =====
              pw.Text('Invoice #: ${invoice.invNbr}', style: pw.TextStyle(fontSize: 8)),
              pw.Text('Customer: ${invoice.customerName}', style: pw.TextStyle(fontSize: 8)),
              pw.Text('Date: ${formatter.format(invoice.date)}', style: pw.TextStyle(fontSize: 8)),
              pw.Text('Cashier: $sellerName', style: pw.TextStyle(fontSize: 8)),
              pw.SizedBox(height: 2),
              pw.Divider(),

              // ===== Products Table =====
              pw.Table(
                columnWidths: {
                  0: pw.FlexColumnWidth(3),
                  1: pw.FlexColumnWidth(1),
                  2: pw.FlexColumnWidth(1),
                  3: pw.FlexColumnWidth(1),
                },
                border: pw.TableBorder.symmetric(
                  inside: pw.BorderSide(width: 0.2),
                  outside: pw.BorderSide(width: 0.2),
                ),
                children: [
                  // Table Header
                  pw.TableRow(
                    children: [
                      pw.Padding(
                          padding: const pw.EdgeInsets.all(2),
                          child: pw.Text('Product', style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold))),
                      pw.Padding(
                          padding: const pw.EdgeInsets.all(2),
                          child: pw.Text('Price', style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold))),
                      pw.Padding(
                          padding: const pw.EdgeInsets.all(2),
                          child: pw.Text('Qty', style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold))),
                      pw.Padding(
                          padding: const pw.EdgeInsets.all(2),
                          child: pw.Text('Total', style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold))),
                    ],
                  ),
                  // Table Rows
                  ...invoice.items.map(
                    (item) => pw.TableRow(
                      children: [
                        pw.Padding(
                            padding: const pw.EdgeInsets.all(2),
                            child: pw.Text(item.namepr, style: const pw.TextStyle(fontSize: 7))),
                        pw.Padding(
                            padding: const pw.EdgeInsets.all(2),
                            child: pw.Text(item.priceOfOne.toStringAsFixed(2), style: const pw.TextStyle(fontSize: 7))),
                        pw.Padding(
                            padding: const pw.EdgeInsets.all(2),
                            child: pw.Text(item.qty.toString(), style: const pw.TextStyle(fontSize: 7))),
                        pw.Padding(
                            padding: const pw.EdgeInsets.all(2),
                            child: pw.Text((item.qty * item.priceOfOne).toStringAsFixed(2),
                                style: const pw.TextStyle(fontSize: 7))),
                      ],
                    ),
                  ),
                ],
              ),
              pw.Divider(),

              // ===== Total =====
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('TOTAL', style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
                  pw.Text(invoice.total.toStringAsFixed(2),
                      style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
                ],
              ),
              pw.SizedBox(height: 5),

              // ===== QR Code =====
              pw.Center(
                child: pw.BarcodeWidget(
                  barcode: pw.Barcode.qrCode(),
                  data: invoice.invNbr,
                  width: 50,
                  height: 50,
                ),
              ),

              pw.SizedBox(height: 5),
              pw.Center(
                child: pw.Text('Thank you for your purchase!',
                    style: pw.TextStyle(fontSize: 8, fontStyle: pw.FontStyle.italic)),
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }
}
