import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/order_provider.dart';
import 'order_detail_screen.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Order History")),

      body: orderProvider.orders.isEmpty
          ? const Center(
              child: Text("No Orders Yet", style: TextStyle(fontSize: 18)),
            )
          : ListView.builder(
              itemCount: orderProvider.orders.length,

              itemBuilder: (context, index) {
                final order = orderProvider.orders[index];

                return Card(
                  margin: const EdgeInsets.all(10),

                  child: ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => OrderDetailScreen(order: order),
                        ),
                      );
                    },

                    leading: const Icon(Icons.receipt_long),

                    title: Text("Order #${index + 1}"),

                    subtitle: Text("\$${order.total.toStringAsFixed(2)}"),
                  ),
                );
              },
            ),
    );
  }
}
