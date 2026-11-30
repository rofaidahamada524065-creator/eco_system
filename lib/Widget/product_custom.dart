import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quize2/Models/cart_model.dart';
import 'package:quize2/Models/product_model.dart';
import 'package:quize2/Provider/cart_provider.dart';

class ProductCustom extends StatelessWidget {
  final Product product;

  new({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final object = context.read<CartProvider>();
    return Expanded(
      child: Card(
        elevation: 10,
        child: Column(
          mainAxisSize: .min,
          children: [
            Center(
              child: Column(
                crossAxisAlignment: .center,
                mainAxisAlignment: .center,
                children: [
                  Container(
                    width: 500,
                    height: 200,
                    child: Image.network(
                      product.image,
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.broken_image),
                    ),
                  ),
                ],
              ),
            ),

            Column(
              crossAxisAlignment: .start,
              mainAxisAlignment: .start,
              children: [
                Text(product.name, style: TextStyle(fontWeight: .bold)),
                SizedBox(height: 10),
                Text(product.description),
              ],
            ),
            SizedBox(height: 250),
            Row(
              children: [
                Text(
                  "\$${product.price},",
                  style: TextStyle(fontWeight: .bold),
                ),
                SizedBox(width: 450),
                FilledButton.icon(
                  onPressed: () {
                    object.AddCart(productId: product.id, quantity: 1);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Center(child: Text("Added succefuly!")),
                      ),
                    );
                  },
                  icon: Icon(Icons.add_shopping_cart),
                  label: Text("cart"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
