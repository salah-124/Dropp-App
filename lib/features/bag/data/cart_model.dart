class CartModel {
  final String cartId;
  final String name;
  final String image;
  int quantity;
  final double totalPrice;

  CartModel({
    required this.name,
    required this.image,
    required this.quantity,
    required this.totalPrice,
    required this.cartId,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      cartId: json['cartId'] ?? '',
      name: json['productName'] ?? '',
      image: json['productCoverUrl'] ?? '',
      quantity: json['quantity'] ?? 0,
      totalPrice: json['totalPrice'] ?? 0,
    );
  }
}
