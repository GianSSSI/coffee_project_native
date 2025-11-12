import 'package:coffee_project_less_packages/helpers/router/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:coffee_project_less_packages/helpers/router/app_router.dart';
import 'package:coffee_project_less_packages/helpers/router/app_routes_path.dart';
import 'package:coffee_project_less_packages/helpers/router/widget/tab_navigator.dart';
import 'package:coffee_project_less_packages/helpers/router/cubit/navigator_cubit.dart';

class MainShellPage extends StatelessWidget {
  MainShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigatorCubit, int>(
      builder: (context, selectedIndex) {
        return Scaffold(
          body: Stack(
            children: [
              _buildOffstageNavigator(
                index: 0,
                selectedIndex: selectedIndex,
                navigatorKey: AppRouter.homeNavKey,
                routes: AppRoutes.homeTabRoutes,
              ),
              _buildOffstageNavigator(
                index: 1,
                selectedIndex: selectedIndex,
                navigatorKey: AppRouter.localCoffeeKey,
                routes: AppRoutes.localTabRoutes,
              ),
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
            showSelectedLabels: false,
            showUnselectedLabels: false,
            currentIndex: selectedIndex,
            onTap: (index) {
              final currentIndex = context.read<NavigatorCubit>().state;

              if (currentIndex == index) {
                _popToRoot(index);
              } else {
                context.read<NavigatorCubit>().setTab(index);
              }
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
              BottomNavigationBarItem(icon: Icon(Icons.coffee), label: ""),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOffstageNavigator({
    required int index,
    required int selectedIndex,
    required GlobalKey<NavigatorState> navigatorKey,
    required Map<String, Widget Function(BuildContext, Object?)> routes,
  }) {
    return Offstage(
      offstage: selectedIndex != index,
      child: TabNavigator(
        navigatorKey: navigatorKey,
        initialRoute: index == 0
            ? AppRoutePath.home.path
            : AppRoutePath.favorites.path,
        routes: routes,
      ),
    );
  }

  void _popToRoot(int index) {
    GlobalKey<NavigatorState> navigatorKey;

    switch (index) {
      case 0:
        navigatorKey = AppRouter.homeNavKey;
        break;
      case 1:
        navigatorKey = AppRouter.localCoffeeKey;
        break;
      default:
        return;
    }

    navigatorKey.currentState?.popUntil((route) => route.isFirst);
  }
}
