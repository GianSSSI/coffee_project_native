import 'package:coffee_project_less_packages/helpers/router/app_routes_path.dart';
import 'package:coffee_project_less_packages/pages/model/local_coffee/local_coffee.dart';
import 'package:coffee_project_less_packages/pages/model/remote_coffee/remote_coffee.dart';
import 'package:coffee_project_less_packages/pages/ui/screens/coffee_favorites_screen.dart';
import 'package:coffee_project_less_packages/pages/ui/screens/coffee_home_screen.dart';
import 'package:coffee_project_less_packages/pages/ui/screens/coffee_local_details_screen.dart';
import 'package:coffee_project_less_packages/pages/ui/screens/coffeee_details_screen.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static final homeTabRoutes = {
    AppRoutePath.home.path: (BuildContext context, Object? args) =>
        const CoffeeHomeScreen(),
    AppRoutePath.details.path: (BuildContext context, Object? args) {
      final coffee = args as RemoteCoffee;
      return CoffeeDetailsScreen(coffee: coffee);
    },
  };

  static final localTabRoutes = {
    AppRoutePath.favorites.path: (BuildContext context, Object? args) =>
        const CoffeeFavoritesScreen(),
    AppRoutePath.localDetails.path: (BuildContext context, Object? args) {
      final coffee = args as LocalCoffee;
      return CoffeeLocalDetailsScreen(coffee: coffee);
    },
  };
}
