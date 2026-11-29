import 'package:eco_system/Provider/product_provider.dart';
import 'package:eco_system/Widget/product_custom.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Icon(Icons.add_shopping_cart, color: Colors.white, size: 30),
          SizedBox(width: 20),
        ],
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 16, 13, 180),
        title: Text(
          "Shoping",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
      ),
      body: Expanded(
        child: Consumer<ProductProvider>(
          builder: (context, value, child) {
            final data = value.productModel?.product;
            if (data == null) {
              value.GetAllproduct();
              return Center(child: CircularProgressIndicator());
            } else {
              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5,
                ),
                itemBuilder: (context, index) =>
                    ProductCustom(product: data[index]),
                itemCount: data.length,
              );
            }
          },
        ),
      ),
    );
  }
}
