import 'package:dropp_app/core/network/api_services.dart';
import 'package:dropp_app/features/shop/data/shop_model.dart';

class ShopRepo {
  final ApiServices apiServices = ApiServices();
  ShopModel? cuurrentItem;

  //Get Products

  Future<List<ShopModel>> getProducts({int page = 1, int pageSize = 10}) async {
    final response = await apiServices.get(
      '/products',
      data: {
        'searchTerm': null,
        'category': null,
        'minPrice': null,
        'maxPrice': null,
        'isInStock': null,
        'sortBy': null,
        'sortOrder': null,
        'page': page,
        'pageSize': pageSize,
      },
    );

    if (response is! Map<String, dynamic>) {
      return [];
    }

    final items = response['items'];

    if (items is! List) {
      return [];
    }

    return items.map((item) => ShopModel.fromJson(item)).toList();
  }
  //Get product id

  Future<ShopModel?> getProductById(String id) async {
    final response = await apiServices.get('/products/$id');

    print('Product Details: $response');

    if (response is! Map<String, dynamic>) {
      print('Invalid response format: $response');
      return null;
    }

    return ShopModel.fromJson(response);
  }

  //CheckOut

  Future<dynamic> checkOut(
    String shippingAddressId,
    String paymentMethod,
  ) async {
    final response = await apiServices.post('/orders/checkout', {
      "shippingAddressId": shippingAddressId,
      "paymentMethod": paymentMethod,
      "couponCode": null,
    });

    print('CheckOut Response: $response');

    if (response is! Map<String, dynamic>) {
      print('Invalid response format: $response');
      return null;
    }

    return response;
  }
}
