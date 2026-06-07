import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/order_model.dart';
import '../../providers/order_provider.dart';
import '../../providers/cart_provider.dart';
import '../../services/firestore_service.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            const SizedBox(height: 20),

            const Text(
              "Order Summary",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Items"),
                        Text(cartProvider.cartItems.length.toString()),
                      ],
                    ),

                    const SizedBox(height: 10),

                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [Text("Delivery"), Text("\$10")],
                    ),

                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Total",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        Text(
                          "\$${(cartProvider.totalPrice + 10).toStringAsFixed(2)}",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            SizedBox(
              height: 50,

              child: ElevatedButton(
                onPressed: () async {
                  print("STEP 1");

                  try {
                    final cartProvider = Provider.of<CartProvider>(
                      context,
                      listen: false,
                    );

                    print("STEP 2");

                    final orderProvider = Provider.of<OrderProvider>(
                      context,
                      listen: false,
                    );

                    print("STEP 3");

                    orderProvider.addOrder(
                      OrderModel(
                        items: List.from(cartProvider.cartItems),
                        total: cartProvider.totalPrice + 10,
                        orderDate: DateTime.now(),
                      ),
                    );

                    print("STEP 4");

                    await FirestoreService().saveOrder(
                      items: cartProvider.cartItems,
                      total: cartProvider.totalPrice + 10,
                    );

                    print("STEP 5");

                    cartProvider.clearCart();

                    print("STEP 6");

                    if (!context.mounted) return;

                    Navigator.popUntil(context, (route) => route.isFirst);

                    print("STEP 7");
                  } catch (e, stackTrace) {
                    print("ERROR FOUND:");
                    print(e);
                    print(stackTrace);

                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text("Error: $e")));
                  }
                },

                child: const Text("Place Order"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
