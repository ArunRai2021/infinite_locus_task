import 'package:flutter/material.dart';
import 'package:infinite_locus_task/viewModels/cart_view_model.dart';
import 'package:infinite_locus_task/viewModels/product_view_model.dart';
import 'package:infinite_locus_task/views/cart_screen.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<ProductViewModel>(context, listen: false).fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    final productVm = Provider.of<ProductViewModel>(context);
    final cartVm = Provider.of<CartViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 1.0,
        title: Text(
          "HomeScreen",
          style: TextStyle(
            fontSize: 14,
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) {
                    return CartScreen();
                  },
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.shopping_cart_checkout),
            ),
          ),
        ],
      ),
      body: productVm.isLoading
          ? Center(child: CircularProgressIndicator())
          : GridView.builder(
        shrinkWrap: true,
              itemCount: productVm.products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemBuilder: (BuildContext context, int index) {
                final product = productVm.products[index];
                final quantity = cartVm.getQuantity(product);
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  width: 200,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        width: 100,
                        height: 65,
                        child: Image.network(product.image.toString()),
                      ),
                      SizedBox(height: 2),
                      Text(
                        product.title.toString(),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        "\$${product.price.toString()}",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      quantity == 0
                          ? GestureDetector(
                              onTap: () {
                                cartVm.addToCart(product);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: 4,
                                  horizontal: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Text(
                                  "Add To Cart",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            )
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    cartVm.removeFromCart(product);
                                  },
                                  icon: Icon(Icons.remove),
                                ),
                                Text(quantity.toString()),
                                IconButton(
                                  onPressed: () {
                                    cartVm.addToCart(product);
                                  },
                                  icon: Icon(Icons.add),
                                ),
                              ],
                            ),
                    ],
                  ),
                );
              },
            ),
      // ListView.builder(
      //         itemCount: productVm.products.length,
      //         itemBuilder: (BuildContext context, int index) {
      //           final product = productVm.products[index];
      //           return Card(
      //             margin: EdgeInsets.all(8),
      //             child: ListTile(
      //               leading: Image.network(product.image.toString()),
      //               title: Text(product.title.toString()),
      //               subtitle: Text("\$${product.price.toString()}"),
      //               trailing: Builder(
      //                 builder: (context) {
      //                   final quantity = cartVm.getQuantity(product);
      //                   return quantity == 0
      //                       ? ElevatedButton(
      //                           onPressed: () {
      //                             cartVm.addToCart(product);
      //                           },
      //                           child: Text("Add To Cart"),
      //                         )
      //                       : Row(
      //                           mainAxisSize: MainAxisSize.min,
      //                           children: [
      //                             IconButton(
      //                               onPressed: () {
      //                                 cartVm.removeFromCart(product);
      //                               },
      //                               icon: Icon(Icons.remove),
      //                             ),
      //                             Text(
      //                               quantity.toString(),
      //                               style: TextStyle(
      //                                 fontWeight: FontWeight.bold,
      //                                 fontSize: 16,
      //                               ),
      //                             ),
      //                             IconButton(
      //                               onPressed: () {
      //                                 cartVm.addToCart(product);
      //                               },
      //                               icon: Icon(Icons.add),
      //                             ),
      //                           ],
      //                         );
      //                 },
      //               ),
      //             ),
      //           );
      //         },
      //       ),
    );
  }
}
