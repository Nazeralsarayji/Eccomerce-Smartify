import 'package:flutter_bloc/flutter_bloc.dart';

class MainScreenCubit extends Cubit<int> {
  MainScreenCubit() : super(0); // الحالة الافتراضية هي الصفحة الأولى

  void changeTab(int index) {
    emit(index);
  }
}
