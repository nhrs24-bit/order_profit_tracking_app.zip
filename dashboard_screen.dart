
import 'package:flutter/material.dart';
import '../models/order_model.dart';
import 'create_order_screen.dart';
import 'analytics_screen.dart';

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  static List<Order> orders = [];

  double get totalSales =>
    orders.fold(0,(sum,o)=>sum+o.total);

  double get totalBalance =>
    orders.fold(0,(sum,o)=>sum+o.balance);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Business Dashboard")),
      body: Column(
        children: [

          Card(child: ListTile(
            title: Text("Total Orders"),
            trailing: Text("${orders.length}")
          )),

          Card(child: ListTile(
            title: Text("Total Sales"),
            trailing: Text("₹$totalSales")
          )),

          Card(child: ListTile(
            title: Text("Pending Balance"),
            trailing: Text("₹$totalBalance")
          )),

          ElevatedButton(
            child: Text("View Analytics"),
            onPressed: (){
              Navigator.push(context,
                MaterialPageRoute(builder: (_) => AnalyticsScreen(orders)));
            },
          )
        ],
      ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          final order = await Navigator.push(context,
            MaterialPageRoute(builder: (_) => CreateOrderScreen()));

          if(order!=null){
            orders.add(order);
            setState(() {});
          }
        },
      ),
    );
  }
}
