import 'package:coffee_project_less_packages/pages/model/base_coffee/base_coffee.dart';

class RemoteCoffee extends BaseCoffee {
  RemoteCoffee({
    required super.id,
    required super.title,
    required super.description,
    required super.image,
    required super.ingredients,
  });

  factory RemoteCoffee.fromJson(Map<String, dynamic> json) {
    List<String> ingredientsList = [];

    final rawIngredients = json['ingredients'];

    if (rawIngredients is String) {
      ingredientsList = rawIngredients.split(',').map((e) => e.trim()).toList();
    } else if (rawIngredients is List) {
      ingredientsList = List<String>.from(rawIngredients);
    }
    return RemoteCoffee(
      id: json['id'].toString(),
      title: json['title'],
      description: json['description'],
      image: json['image'],
      ingredients: ingredientsList,
    );
  }

  Map<String, dynamic> toJson(RemoteCoffee remoteCoffee) {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image': image,
      'ingedients': ingredients,
    };
  }
}
