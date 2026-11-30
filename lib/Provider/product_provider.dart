import 'package:flutter/widgets.dart';
import 'package:quize2/Models/product_model.dart';
import 'package:quize2/Services/product_services.dart';

class ProductProvider extends ChangeNotifier {
  ProductModel? productModel;
  Future<void> GetAllproduct() async {
    productModel = await ProductServices.GetAllProductRequest();
    notifyListeners();
  }
}
