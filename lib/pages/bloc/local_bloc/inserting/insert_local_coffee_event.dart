part of 'insert_local_coffee_bloc.dart';

sealed class InsertLocalCoffeeEvent extends Equatable {
  const InsertLocalCoffeeEvent();

  @override
  List<Object> get props => [];
}

final class InsertCoffeeViaXml extends InsertLocalCoffeeEvent {
  final RemoteCoffee remoteCoffee; // conveert in handler, to localcof
  final String label;

  const InsertCoffeeViaXml({required this.remoteCoffee, required this.label});
}
