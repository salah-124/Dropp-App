import 'package:dropp_app/core/network/api_services.dart';

class AddressRepo {
  ApiServices apiServices = ApiServices();

  Future<dynamic> addAddress({
    required String state,
    required String city,
    required String street,
    required String apartment,
    required String phoneNumber,
    required String notes,
  }) async {
    try {
      final response = await apiServices.post('/addresses', {
        "state": state,
        "city": city,
        "street": street,
        "apartment": apartment,
        "phoneNumber": phoneNumber,
        "notes": notes,
      });

      print('ADDRESS RESPONSE: $response');

      return response;
    } catch (e) {
      print('ADDRESS ERROR: $e');
      return false;
    }
  }
}
