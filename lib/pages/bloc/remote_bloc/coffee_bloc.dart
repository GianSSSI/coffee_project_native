import 'package:bloc/bloc.dart';
import 'package:coffee_project_less_packages/helpers/exceptions/api_exception.dart';
import 'package:coffee_project_less_packages/pages/model/remote_coffee/remote_coffee.dart';
import 'package:coffee_project_less_packages/pages/repository/remote_coffee_repository/remote_coffee_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'coffee_event.dart';
part 'coffee_state.dart';

class RemoteCoffeeBloc extends Bloc<CoffeeEvent, CoffeeState> {
  final RemoteCoffeeRepository _coffeeRepository;

  RemoteCoffeeBloc({required RemoteCoffeeRepository coffeeRepository})
    : _coffeeRepository = coffeeRepository,
      super(const CoffeeState()) {
    on<FetchHotCoffee>((event, emit) async {
      emit(state.copyWith(status: CoffeeStatus.loading));
      try {
        final response = await _coffeeRepository.getHotCoffees();
        emit(
          state.copyWith(status: CoffeeStatus.success, coffeeList: response),
        );
      } on ApiException catch (e) {
        emit(
          state.copyWith(status: CoffeeStatus.failure, errorMessage: e.message),
        );
      }
    });
  }
}
