import 'package:flutter_application_1/product.dart';

class Productmodel{
  final  String? name;
  final String ?image;
  final  double ?price;
  final String ?description;
  final String ?category;
  final double ?rating;
  Productmodel( {required this.image, required this.name,required this.price, required this.description, required this.category, required this.rating});

  static Productmodel fromJson(Map<String ,dynamic> json){
    return Productmodel(
        name: json['title'] ?? 'No Name',
        image: json['thumbnail'] ?? '',
        price: json['price'] ?? 0,
        description: json['description'] ?? 'No Description',
        category: json['category'] ?? 'No Category',
        rating: json['rating']?.toDouble(),
    );
  }
}