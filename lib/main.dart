import 'package:coffee_project_less_packages/helpers/router/cubit/navigator_cubit.dart';
import 'package:coffee_project_less_packages/helpers/router/widget/main_shell.dart';
import 'package:coffee_project_less_packages/pages/bloc/local_bloc/fetching/fetch_local_coffee_bloc.dart';
import 'package:coffee_project_less_packages/pages/bloc/local_bloc/inserting/insert_local_coffee_bloc.dart';
import 'package:coffee_project_less_packages/pages/bloc/remote_bloc/coffee_bloc.dart';
import 'package:coffee_project_less_packages/pages/repository/local_coffee_repository/local_coffee_repository.dart';
import 'package:coffee_project_less_packages/pages/repository/remote_coffee_repository/remote_coffee_repository.dart';
import 'package:coffee_project_less_packages/services/api/api_services.dart';
import 'package:coffee_project_less_packages/services/database/coffee_dao.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  final api = ApiService();
  final dao = CoffeeDao();
  final remoteCoffeeeRepo = RemoteCoffeeRepository(apiService: api);
  final localCoffeeRepo = LocalCoffeeRepository(coffeDao: dao);
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => NavigatorCubit()),
        BlocProvider(
          create: (context) =>
              RemoteCoffeeBloc(coffeeRepository: remoteCoffeeeRepo),
        ),
        BlocProvider(
          create: (context) =>
              InsertLocalCoffeeBloc(localCoffeeRepository: localCoffeeRepo),
        ),
        BlocProvider(
          create: (context) =>
              FetchLocalCoffeeBloc(localCoffeeRepository: localCoffeeRepo),
        ),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MainShellPage());
  }
}
