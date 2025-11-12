import 'package:coffee_project_less_packages/helpers/exceptions/sql_exception.dart';
import 'package:coffee_project_less_packages/pages/model/local_coffee/local_coffee.dart';
import 'package:coffee_project_less_packages/services/database/coffee_dao.dart';

class LocalCoffeeRepository {
  static final LocalCoffeeRepository _instance =
      LocalCoffeeRepository._internal();

  late final CoffeeDao _coffeeDao;

  factory LocalCoffeeRepository({CoffeeDao? coffeDao}) {
    if (coffeDao != null) {
      _instance._coffeeDao = coffeDao;
    }

    return _instance;
  }

  LocalCoffeeRepository._internal();

  Future<int> intsertCoffee({required LocalCoffee localCoffee}) async {
    try {
      final coffeeId = await _coffeeDao.insertCoffeeViaXml(localCoffee);
      return coffeeId;
    } on SqlException catch (_) {
      rethrow;
    }
  }

  Future<List<LocalCoffee>> getAllCoffee() async {
    try {
      return await _coffeeDao.getAllCoffeeViaXml();
    } on SqlException catch (_) {
      rethrow;
    }
  }
}
