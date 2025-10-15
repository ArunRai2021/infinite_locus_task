import 'package:flutter/material.dart';
import 'package:infinite_locus_task/viewModels/cart_view_model.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartVm = Provider.of<CartViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 1.0,
        title: Text(
          "CartScreen",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),
      body: cartVm.cartItems.isEmpty
          ? Center(
              child: Text(
                "No items are available",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            )
          : ListView(
              children: cartVm.cartItems.entries.map((entry) {
                final product = entry.key;
                final qty = entry.value;
                return Card(
                  child: ListTile(
                    leading: Image.network(
                      product.image.toString(),
                      height: 50,
                      width: 50,
                    ),
                    title: Text(
                      product.title.toString(),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      "\$${product.price.toString()}",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            cartVm.removeFromCart(product);
                            if (cartVm.cartItems.isEmpty) {
                              Navigator.pop(context);
                            }
                          },
                          icon: Icon(Icons.remove),
                        ),
                        Text(
                          qty.toString(),
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),

                        IconButton(
                          onPressed: () {
                            cartVm.addToCart(product);
                          },
                          icon: Icon(Icons.add),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
    );
  }
}
