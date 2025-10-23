import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/cart_item.dart';

class CartRepositoryImpl {
  final SharedPreferences sharedPreferences;

  CartRepositoryImpl(this.sharedPreferences);

  Future<void> saveCart(List<CartItem> items) async {
    final jsonString = jsonEncode(items.map((e) => e.toJson()).toList());
    await sharedPreferences.setString(AppConstants.cartKey, jsonString);
  }

  Future<List<CartItem>> getCart() async {
    final jsonString = sharedPreferences.getString(AppConstants.cartKey);
    if (jsonString == null) return [];
    final jsonList = jsonDecode(jsonString) as List;
    return jsonList.map((e) => CartItem.fromJson(e)).toList();
  }

  Future<void> clearCart() async {
    await sharedPreferences.remove(AppConstants.cartKey);
  }
}

extension _CartItemJson on CartItem {
  Map<String, dynamic> toJson() => {
        'menuId': menuId,
        'menuName': menuName,
        'price': price,
        'quantity': quantity,
      };

  static CartItem fromJson(Map<String, dynamic> json) => CartItem(
        menuId: json['menuId'],
        menuName: json['menuName'],
        price: (json['price'] as num).toDouble(),
        quantity: json['quantity'],
      );
}