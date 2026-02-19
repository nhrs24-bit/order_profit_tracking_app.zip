
import 'dart:io';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import '../models/order_model.dart';

Future<File> generateInvoice(Order order) async {

  final pdf = pw.Document();

  pdf.addPage(
    pw.Page(
      build: (context) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [

          pw.Text("INVOICE", style: pw.TextStyle(fontSize: 24)),

          pw.SizedBox(height:20),

          pw.Text("Customer: ${order.customerName}"),
          pw.Text("Date: ${order.date}"),

          pw.SizedBox(height:10),

          pw.Text("Total: ₹${order.total}"),
          pw.Text("Advance: ₹${order.advance}"),
          pw.Text("Balance: ₹${order.balance}"),
        ],
      )
    )
  );

  final dir = await getApplicationDocumentsDirectory();
  final file = File("${dir.path}/invoice_${DateTime.now().millisecondsSinceEpoch}.pdf");

  await file.writeAsBytes(await pdf.save());
  return file;
}
