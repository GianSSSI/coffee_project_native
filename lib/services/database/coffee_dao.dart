import 'dart:convert';
import 'package:coffee_project_less_packages/helpers/xml_query/query_loader.dart';
import 'package:coffee_project_less_packages/pages/model/local_coffee/local_coffee.dart';
import 'package:coffee_project_less_packages/services/database/app_database.dart';

class CoffeeDao {
  static final CoffeeDao _instance = CoffeeDao._internal();
  factory CoffeeDao() => _instance;

  CoffeeDao._internal();

  final AppDatabase _appDatabase = AppDatabase();

  Future<int> insertCoffeeViaXml(LocalCoffee coffee) async {
    await XmlQueryLoader.loadQueries();
    final db = await _appDatabase.database;

    final sqlInsert = XmlQueryLoader.get('insert_coffee');

    return await db.rawInsert(sqlInsert, [
      coffee.id,
      coffee.title,
      coffee.description,
      coffee.image,
      jsonEncode(coffee.ingredients),
      coffee.label,
    ]);
  }

  Future<List<LocalCoffee>> getAllCoffeeViaXml() async {
    await XmlQueryLoader.loadQueries();
    final db = await _appDatabase.database;
    final sql = XmlQueryLoader.get('get_all_coffee');

    final result = await db.rawQuery(sql);
    return result.map((row) => LocalCoffee.fromJson(row)).toList();
  }
}
