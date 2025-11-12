import 'package:bloc/bloc.dart';
import 'package:coffee_project_less_packages/helpers/exceptions/sql_exception.dart';
import 'package:coffee_project_less_packages/pages/model/local_coffee/local_coffee.dart';
import 'package:coffee_project_less_packages/pages/model/remote_coffee/remote_coffee.dart';
import 'package:coffee_project_less_packages/pages/repository/local_coffee_repository/local_coffee_repository.dart';

import 'package:equatable/equatable.dart';

part 'insert_local_coffee_event.dart';
part 'insert_local_coffee_state.dart';

class InsertLocalCoffeeBloc
    extends Bloc<InsertLocalCoffeeEvent, InsertLocalCoffeeState> {
  final LocalCoffeeRepository _localCoffeeRepository;
  InsertLocalCoffeeBloc({required LocalCoffeeRepository localCoffeeRepository})
    : _localCoffeeRepository = localCoffeeRepository,
      super(InsertLocalCoffeeState()) {
    on<InsertCoffeeViaXml>((event, emit) async {
      emit(state.copyWith(status: InsertCoffeeStatus.loading));
      try {
        final localCoffee = LocalCoffee.fromRemoteCoffee(
          event.remoteCoffee,
          label: event.label,
        );
        final response = await _localCoffeeRepository.intsertCoffee(
          localCoffee: localCoffee,
        );

        emit(
          state.copyWith(
            status: InsertCoffeeStatus.success,
            coffeeId: response,
          ),
        );
      } on SqlException catch (e) {
        emit(
          state.copyWith(
            status: InsertCoffeeStatus.failed,
            errorMessage: e.message,
          ),
        );
      }
    });
  }
}
