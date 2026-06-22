import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../Data/CategoriesModel.dart';
import '../../../Data/ReportModel.dart';
import '../BLoC/report_event.dart';
import '../BLoC/report_state.dart';

class ReportsBloc extends Bloc<ReportsEvent, ReportsState> {
  ReportsBloc() : super(ReportsLoading()) {
    on<FetchReports>((event, emit) async {
      emit(ReportsLoading());

      await Future.delayed(const Duration(seconds: 1));

      final data = ReportData(
        totalRevenue: 414000,
        totalOrders: 54,
        completionRate: 94.0,
        avgOrderValue: 7666,

        revenueChange: 12.0,
        ordersChange: 8.0,
        completionRateChange: 1.0,
        avgOrderValueChange: 3.0,

        weeklyRevenue: [150, 250, 180, 320, 280, 410, 190],
        weeklyOrders: [10, 15, 12, 20, 18, 25, 14],

        topProducts: [
          ProductItem("أرز بسمتي", "216,000 د.ع", true),
          ProductItem("دجاج كامل", "175,000 د.ع", true),
          ProductItem("زيت نباتي", "150,000 د.ع", true),
        ],

        orderDistribution: [
          OrderDistribution("مكتملة", 231, 90.0, Colors.green),
          OrderDistribution("قيد التوصيل", 8, 3.0, Colors.purple),
          OrderDistribution("جاري التجهيز", 5, 2.0, Colors.blue),
          OrderDistribution("بانتظار", 3, 1.0, Colors.orange),
          OrderDistribution("ملغية", 10, 4.0, Colors.red),
        ],
      );

      emit(ReportsLoaded(data));
    });
  }
}