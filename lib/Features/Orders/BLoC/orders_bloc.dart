import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Data/OrdersModel.dart';
import 'orders_event.dart';
import 'orders_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  OrdersBloc() : super(OrdersLoading()) {
    on<FetchOrders>((event, emit) async {
      emit(OrdersLoading());
      try {
        await Future.delayed(const Duration(milliseconds: 800));

        List<OrderModel> mockOrders = [
          OrderModel(id: "ORD-3021", customerName: "فاطمة الجبوري", status: "جاري التجهيز", total: "8,700 د.ع", isCompleted: false),
          OrderModel(id: "ORD-3020", customerName: "محمد العبيدي", status: "في الطريق", total: "15,000 د.ع", isCompleted: false),
          OrderModel(id: "ORD-3019", customerName: "أحمد الكريمي", status: "مكتملة", total: "10,000 د.ع", isCompleted: true),
        ];

        List<OrderModel> filtered = mockOrders.where((o) => o.isCompleted == event.isCompleted).toList();
        emit(OrdersLoaded(filtered));

        emit(OrdersLoaded(filtered));
      } catch (e) {
        emit(OrdersError("حدث خطأ أثناء تحميل الطلبات"));
      }
    });
  }
}