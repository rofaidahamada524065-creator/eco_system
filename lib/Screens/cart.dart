import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quize2/Provider/cart_provider.dart';
import 'package:quize2/Widget/cart_custom.dart';

class MyWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 16, 13, 180),
        title: Text(
          "Your Cart",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
      ),

      body: Consumer<CartProvider>(
        builder: (context, value, child) {
          final data = value.cartModel?.cart;
          if (data == null) {
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemBuilder: (context, index) => CartCustom(cart: data[index]),
              itemCount: data.length,
            );
          }
        },
      ),
    );
  }
}
