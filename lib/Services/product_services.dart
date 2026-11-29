import 'package:dio/dio.dart';
import 'package:eco_system/Models/product_model.dart';

class ProductServices {
  static Dio dio = Dio();
  static Future<ProductModel> GetAllProductRequest() async {
    try {
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/products",
      );
      return ProductModel.fromjson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error :${other.toString()}");
    }
  }
}
