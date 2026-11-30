import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quize2/Models/cart_model.dart';
import 'package:quize2/Provider/product_provider.dart';
import 'package:quize2/Screens/cart.dart';
import 'package:quize2/Widget/product_custom.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MyWidget()),
              );
            },
            icon: Icon(Icons.add_shopping_cart),
            color: Colors.white,
          ),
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
