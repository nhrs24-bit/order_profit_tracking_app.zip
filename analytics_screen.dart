
import 'package:flutter/material.dart';
import '../models/order_model.dart';

class AnalyticsScreen extends StatelessWidget {

  final List<Order> orders;
  AnalyticsScreen(this.orders);

  @override
  Widget build(BuildContext context) {

    Map<String,int> customerCount = {};
    for(var o in orders){
      customerCount[o.customerName] =
        (customerCount[o.customerName] ?? 0) + 1;
    }

    return Scaffold(
      appBar: AppBar(title: Text("Business Analytics")),
      body: ListView(
        children: customerCount.entries.map((e)=>
          ListTile(
            title: Text(e.key),
            trailing: Text("Orders: ${e.value}")
          )
        ).toList(),
      ),
    );
  }
}
