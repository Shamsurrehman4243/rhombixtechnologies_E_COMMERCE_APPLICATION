import 'cart_item.dart';

class OrderModel {
  final List<CartItem> items;
  final double total;
  final DateTime orderDate;

  OrderModel({
    required this.items,
    required this.total,
    required this.orderDate,
  });
}
