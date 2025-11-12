import 'package:coffee_project_less_packages/helpers/router/app_routes_path.dart';
import 'package:coffee_project_less_packages/pages/bloc/local_bloc/fetching/fetch_local_coffee_bloc.dart';
import 'package:coffee_project_less_packages/pages/ui/widgets/coffee_list_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoffeeFavoritesScreen extends StatefulWidget {
  const CoffeeFavoritesScreen({super.key});

  @override
  State<CoffeeFavoritesScreen> createState() => _CoffeeFavoritesScreenState();
}

class _CoffeeFavoritesScreenState extends State<CoffeeFavoritesScreen> {
  @override
  void initState() {
    context.read<FetchLocalCoffeeBloc>().add(FetchLocalCoffee());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Coffee List")),
      body: BlocBuilder<FetchLocalCoffeeBloc, FetchLocalCoffeeState>(
        builder: (context, state) {
          if (state.status == FetchCoffeeStatus.failed) {
            return Center(child: Text(state.errorMessage!));
          }

          if (state.status == FetchCoffeeStatus.success) {
            final coffeeList = state.coffeeList;

            if (coffeeList.isEmpty) {
              return const Center(
                child: Text(
                  "No saved coffee yet",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              );
            }

            return ListView.builder(
              itemCount: coffeeList.length,
              itemBuilder: (context, index) {
                final coffee = coffeeList[index];
                return InkWell(
                  onTap: () => Navigator.of(context).pushNamed(
                    AppRoutePath.localDetails.path,
                    arguments: coffee,
                  ),
                  child: CoffeeListCard(coffee: coffee),
                );
              },
            );
          }

          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
