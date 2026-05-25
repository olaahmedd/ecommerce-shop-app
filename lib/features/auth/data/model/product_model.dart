class ProductModel {
  final String name;
  final String description;
  final String price;
  final String image;
  final String rating;

  ProductModel({
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.rating
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      name: json['title'],
      description: json['description'],
      rating: json['rating'].toString(),
      price: json['price'].toString(),
      image: json['image_path'],
    );
  }
}