import 'package:eco_system/Models/cart_model.dart';
import 'package:eco_system/Services/cart_services.dart';
import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  CartModel? cartModel;
  Future<void> GetAllCart() async {
    cartModel = await CartServices.GetAllRequestCart();
    notifyListeners();
  }

  Future<void> AddCart({required int productId, required int quantity}) async {
    await CartServices.AddRequestCart(productId: productId, quantity: quantity);
    await GetAllCart();
  }

  Future<void> UpdateCart({required int id, required int quantity}) async {
    await CartServices.UpdateRequestCart(id: id, quantity: quantity);
    await GetAllCart();
  }

  Future<void> DeleteCart({required int cartId}) async {
    await CartServices.DeleteRequestCart(cartId: cartId);
    await GetAllCart();
  }
}
