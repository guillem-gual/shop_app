import 'dart:convert';

class Products {
  bool available;
  String name;
  String? picture;
  int price;

  Products({
    required this.available,
    required this.name,
    this.picture,
    required this.price,
  });

  factory Products.fromJson(String str) => Products.fromJson(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Products.fromMap(Map<String, dynamic> json) {
    return Products(
      available: json['available'],
      name: json['name'],
      picture: json['picture'],
      price: json['price'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'available': available,
      'name': name,
      'picture': picture,
      'price': price,
    };
  }
}