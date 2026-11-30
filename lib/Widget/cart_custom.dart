import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quize2/Models/cart_model.dart';
import 'package:quize2/Provider/cart_provider.dart';

class CartCustom extends StatelessWidget {
  final Cart cart;

  const new({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    final object = context.read<CartProvider>();
    return Card(
      elevation: 10,
      child: ListTile(
        leading: Container(
          width: 70,
          height: 70,
          child: Image.network(
            cart.image,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.broken_image, size: 40),
          ),
        ),
        title: Text("${cart.productName}"),
        subtitle: Text("\$${cart.price}"),
        trailing: Row(
          mainAxisSize: .min,
          children: [
            IconButton(
              onPressed: () {
                object.UpdateCart(id: cart.id, quantity: cart.quantity + 1);
              },
              icon: Icon(Icons.add),
            ),
            Text("${cart.quantity}"),
            IconButton(
              onPressed: () {
                if (cart.quantity > 1) {
                  object.UpdateCart(id: cart.id, quantity: cart.quantity - 1);
                }
              },
              icon: Icon(Icons.remove),
            ),
            IconButton(
              onPressed: () {
                object.DeleteCart(cartId: cart.id);
              },
              icon: Icon(Icons.delete, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
