import 'package:flutter_bloc/flutter_bloc.dart';

import 'categories_event.dart';
import 'categories_state.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  CategoriesBloc() : super(ProductsLoading()) {
    on<FetchProducts>((event, emit) async {
      emit(ProductsLoading());
      // محاكاة جلب البيانات
      await Future.delayed(const Duration(seconds: 1));
      emit(ProductsLoaded([/* بياناتك هنا */]));
    });
  }
}