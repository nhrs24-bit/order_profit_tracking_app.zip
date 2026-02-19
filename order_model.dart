
class Order {
  String customerName;
  double total;
  double advance;
  double balance;
  DateTime date;

  Order({
    required this.customerName,
    required this.total,
    required this.advance,
    required this.balance,
    required this.date,
  });
}
