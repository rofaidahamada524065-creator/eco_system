import 'package:eco_system/Models/product_model.dart';
import 'package:eco_system/Services/product_services.dart';
import 'package:flutter/widgets.dart';

class ProductProvider extends ChangeNotifier {
  ProductModel? productModel;
  Future<void> GetAllproduct() async {
    productModel = await ProductServices.GetAllProductRequest();
    notifyListeners();
  }
}
