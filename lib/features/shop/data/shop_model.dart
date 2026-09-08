class ShopModel {
  final String id;
  final String name;
  final String desc;
  final String image;
  final double price;
  final double rating;

  ShopModel({
    required this.id,
    required this.name,
    required this.desc,
    required this.image,
    required this.price,
    required this.rating,
  });

  factory ShopModel.fromJson(Map<String, dynamic> json) {
    return ShopModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      desc: json['description'] ?? '',
      image: json['coverPictureUrl'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      rating: (json['rating'] ?? 0).toDouble(),
    );
  }
}
