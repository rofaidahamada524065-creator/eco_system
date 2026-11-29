import 'package:eco_system/Models/product_model.dart';
import 'package:flutter/material.dart';

class ProductCustom extends StatelessWidget {
  final Product product;

  const new({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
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
                  onPressed: () {},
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
