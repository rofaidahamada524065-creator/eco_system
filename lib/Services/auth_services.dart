import 'package:dio/dio.dart';
import 'package:eco_system/Models/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthServices {
  static Dio dio = Dio();
  static Future<AuthModel> LoginRequest({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/login",
        data: {"email": email, "password": password},
      );

      AuthModel auth = AuthModel.fromjson(response.data);
      SharedPreferences preferences = await SharedPreferences.getInstance();
      await preferences.setString("token", auth.data!["token"]);
      return auth;
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error Login ${other.toString()}");
    }
  }

  static Future<AuthModel> SignUpRequest({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/register",
        data: {
          "email": email,
          "password": password,
          "name": name,
          "phone": phone,
        },
      );

      return AuthModel.fromjson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error SignUp ${other.toString()}");
    }
  }
}
