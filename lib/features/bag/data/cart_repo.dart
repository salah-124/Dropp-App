import 'package:dropp_app/core/network/api_services.dart';
import 'package:dropp_app/features/auth/data/auth_model.dart';

class CartRepo {
  final ApiServices apiServices = ApiServices();
  AuthModel? addCart;
// Add To Cart
  Future<dynamic> addToCart(String productId, int quantity) async {
    final response = await apiServices.post('/cart/items', {
      'productId': productId,
      'quantity': quantity,
    });

    print('Add To Cart Response: $response');

    return true;
  }

  // get Cart
  Future<dynamic> getCart() async {
  final response = await apiServices.get('/cart');

  print('Cart Response: $response');

  return response;
}
}
