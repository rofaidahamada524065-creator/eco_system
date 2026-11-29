import 'package:dio/dio.dart';
import 'package:eco_system/Models/cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartServices {
  static Dio dio = Dio();
  static Future<CartModel> GetAllRequestCart() async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? tok = pref.getString("token");
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/Cart",
        options: Options(headers: {"Authorization": "Bearer $tok"}),
      );
      return CartModel.fromjson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error Cart Get All ${other.toString()}");
    }
  }

  static Future<void> AddRequestCart({
    required int productId,
    required int quantity,
  }) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? tok = pref.getString("token");
      await dio.post(
        "https://e-shoppingapi.runasp.net/api/Cart",
        options: Options(headers: {"Authorization": "Bearer $tok"}),
        data: {"productId": productId, "quantity": quantity},
      );
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error Cart Get All ${other.toString()}");
    }
  }

  static Future<void> UpdateRequestCart({
    required int id,
    required int quantity,
  }) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? tok = pref.getString("token");
      await dio.put(
        "https://e-shoppingapi.runasp.net/api/Cart/$id",
        options: Options(headers: {"Authorization": "Bearer $tok"}),
        data: {"quantity": quantity},
      );
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error : ${other.toString()}");
    }
  }

  static Future<void> DeleteRequestCart({required int cartId}) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? tok = pref.getString("token");
      await dio.delete(
        "https://e-shoppingapi.runasp.net/api/Cart/$cartId",
        options: Options(headers: {"Authorization": "Bearer $tok"}),
      );
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error :${other.toString()}");
    }
  }
}
