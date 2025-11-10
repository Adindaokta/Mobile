class ServiceModel {
  final String id;
  final String title;
  final int price;
  final String description;
  final String image;

  ServiceModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'].toString(),
      title: json['title'] ?? '',
      price: json['price'] is int
          ? json['price']
          : int.tryParse(json['price'].toString()) ?? 0,
      description: json['description'] ?? '',
      image: json['image'] ?? '',
    );
  }
}
