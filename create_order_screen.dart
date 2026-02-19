
import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../utils/invoice_generator.dart';
import '../services/google_drive_service.dart';

class CreateOrderScreen extends StatefulWidget {
  @override
  _CreateOrderScreenState createState() => _CreateOrderScreenState();
}

class _CreateOrderScreenState extends State<CreateOrderScreen> {

  final name = TextEditingController();
  final total = TextEditingController();
  final advance = TextEditingController();

  bool loading=false;

  Future save() async {

    setState(()=>loading=true);

    double t = double.tryParse(total.text) ?? 0;
    double adv = double.tryParse(advance.text) ?? 0;

    final order = Order(
      customerName: name.text,
      total: t,
      advance: adv,
      balance: t-adv,
      date: DateTime.now(),
    );

    final invoiceFile = await generateInvoice(order);
    await GoogleDriveService.uploadFile(invoiceFile);

    setState(()=>loading=false);

    Navigator.pop(context, order);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Order")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(controller:name, decoration:InputDecoration(labelText:"Customer")),
            TextField(controller:total, decoration:InputDecoration(labelText:"Total")),
            TextField(controller:advance, decoration:InputDecoration(labelText:"Advance")),

            SizedBox(height:20),

            loading
            ? CircularProgressIndicator()
            : ElevatedButton(
                onPressed: save,
                child: Text("Save + Generate Invoice + Upload to Drive")
              )
          ],
        ),
      ),
    );
  }
}
