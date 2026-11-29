class CartModel {
  final List<Cart> cart;

  new({required this.cart});
  factory CartModel.fromjson(Map json) {
    final templist = json["data"]
        .map<Cart>(
          (item) => Cart(
            id: item["id"],
            productId: item["productId"],
            productName: item["productName"],
            price: item["price"],
            image: item["image"],
            description: item["description"],
            quantity: item["quantity"],
          ),
        )
        .toList();
    return CartModel(cart: templist);
  }
}

class Cart {
  //id, productId, productName, price, image, description, quantity.
  final int id;
  final int productId;
  final String productName;
  final num price;
  final String image;
  final String description;
  final int quantity;

  new({
    required this.id,
    required this.productId,
    required this.productName,
    required this.price,
    required this.image,
    required this.description,
    required this.quantity,
  });
}
