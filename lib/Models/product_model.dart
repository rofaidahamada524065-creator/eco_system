class ProductModel {
  final String message;
  final bool status;
  final List<Product> product;

  factory ProductModel.fromjson(Map json) {
    final templist = json["data"]
        .map<Product>(
          (item) => Product(
            id: item["id"],
            name: item["name"],
            image: item["image"],
            description: item["description"],
            price: item["price"],
          ),
        )
        .toList();
    return ProductModel(
      message: json["message"],
      status: json["status"],
      product: templist,
    );
  }

  new({required this.message, required this.status, required this.product});
}

class Product {
  final int id;
  final String name;
  final String image;
  final String description;
  final num price;

  new({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
    required this.price,
  });
}
