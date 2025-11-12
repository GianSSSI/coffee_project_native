import 'package:bloc/bloc.dart';
import 'package:coffee_project_less_packages/helpers/exceptions/sql_exception.dart';
import 'package:coffee_project_less_packages/pages/model/local_coffee/local_coffee.dart';
import 'package:coffee_project_less_packages/pages/repository/local_coffee_repository/local_coffee_repository.dart';

import 'package:equatable/equatable.dart';

part 'fetch_local_coffee_event.dart';
part 'fetch_local_coffee_state.dart';

class FetchLocalCoffeeBloc
    extends Bloc<FetchLocalCoffeeEvent, FetchLocalCoffeeState> {
  final LocalCoffeeRepository _localCoffeeRepository;
  FetchLocalCoffeeBloc({required LocalCoffeeRepository localCoffeeRepository})
    : _localCoffeeRepository = localCoffeeRepository,
      super(FetchLocalCoffeeState()) {
    on<FetchLocalCoffee>((event, emit) async {
      emit(state.copyWith(status: FetchCoffeeStatus.loading));

      try {
        final response = await _localCoffeeRepository.getAllCoffee();
        emit(
          state.copyWith(
            status: FetchCoffeeStatus.success,
            coffeeList: response,
          ),
        );
      } on SqlException catch (e) {
        emit(
          state.copyWith(
            status: FetchCoffeeStatus.failed,
            errorMessage: e.message,
          ),
        );
      }
    });
  }
}
