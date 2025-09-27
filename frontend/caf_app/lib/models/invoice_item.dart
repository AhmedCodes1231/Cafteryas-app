import 'package:caf_app/models/item.dart';

class InvoiceItem {
  final Item item;
  int quantity;
  double price;
  double total;

  InvoiceItem({
    required this.item,
    this.quantity = 1,
    required this.price,
  }) : total = price * quantity;

  Map<String, dynamic> toJson() => {
    'item_id': item.id,
    'quantity': quantity,
    'price': price,
    'total': total,
  };
}
