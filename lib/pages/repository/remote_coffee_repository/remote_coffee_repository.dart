import 'package:coffee_project_less_packages/helpers/exceptions/api_exception.dart';
import 'package:coffee_project_less_packages/pages/model/remote_coffee/remote_coffee.dart';
import 'package:coffee_project_less_packages/services/api/api_services.dart';

class RemoteCoffeeRepository {
  static final RemoteCoffeeRepository _instance =
      RemoteCoffeeRepository._internal();

  late final ApiService _apiService;

  factory RemoteCoffeeRepository({ApiService? apiService}) {
    if (apiService != null) {
      _instance._apiService = apiService;
    }
    return _instance;
  }

  RemoteCoffeeRepository._internal();

  Future<List<RemoteCoffee>> getHotCoffees() async {
    try {
      final coffeeResponse = await _apiService.get('hot');

      return (coffeeResponse as List)
          .map((json) => RemoteCoffee.fromJson(json))
          .toList();
    } on ApiException catch (e) {
      throw ApiException(e.message);
    }
  }
}
