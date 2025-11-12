import 'package:bloc/bloc.dart';

class NavigatorCubit extends Cubit<int> {
  NavigatorCubit() : super(0);

  void setTab(int index) {
    emit(index);
  }
}
