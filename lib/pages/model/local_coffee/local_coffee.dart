import 'package:coffee_project_less_packages/pages/model/base_coffee/base_coffee.dart';
import 'package:coffee_project_less_packages/pages/model/remote_coffee/remote_coffee.dart';

class LocalCoffee extends BaseCoffee {
  final String label;

  LocalCoffee({
    required super.id,
    required super.title,
    required super.description,
    required super.image,
    required super.ingredients,
    required this.label,
  });

  factory LocalCoffee.fromJson(Map<String, dynamic> json) {
    List<String> ingredientsList = [];

    final rawIngredients = json['ingredients'];

    if (rawIngredients is String) {
      ingredientsList = rawIngredients.split(',').map((e) => e.trim()).toList();
    } else if (rawIngredients is List) {
      ingredientsList = List<String>.from(rawIngredients);
    }

    return LocalCoffee(
      id: json['id'].toString(),
      title: json['title'],
      description: json['description'],
      image: json['image'],
      ingredients: ingredientsList,
      label: json['label'],
    );
  }

  Map<String, dynamic> toJson(LocalCoffee localCoffee) {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image': image,
      'ingedients': ingredients,
    };
  }

  factory LocalCoffee.fromRemoteCoffee(
    RemoteCoffee remoteCoffee, {
    String label = '',
  }) {
    return LocalCoffee(
      id: remoteCoffee.id,
      title: remoteCoffee.title,
      description: remoteCoffee.description,
      image: remoteCoffee.image,
      ingredients: remoteCoffee.ingredients,
      label: label,
    );
  }
}
