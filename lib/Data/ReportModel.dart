import 'CategoriesModel.dart';
import 'package:flutter/material.dart';

class ReportData {
  // الإحصائيات الأساسية
  final double totalRevenue;
  final int totalOrders;
  final double completionRate;
  final double avgOrderValue;

  // نسب التغير (مثلاً 12.0 تعني زيادة 12%)
  final double revenueChange;
  final double ordersChange;
  final double completionRateChange;
  final double avgOrderValueChange;

  // البيانات للرسوم البيانية
  final List<double> weeklyRevenue; // للأعمدة
  final List<double> weeklyOrders;   // للمنحنى البياني

  // القوائم التفصيلية
  final List<ProductItem> topProducts;
  final List<OrderDistribution> orderDistribution; // لتوزيع الطلبات (مكتملة، قيد التجهيز، إلخ)

  ReportData({
    required this.totalRevenue,
    required this.totalOrders,
    required this.completionRate,
    required this.avgOrderValue,
    required this.revenueChange,
    required this.ordersChange,
    required this.completionRateChange,
    required this.avgOrderValueChange,
    required this.weeklyRevenue,
    required this.weeklyOrders,
    required this.topProducts,
    required this.orderDistribution,
  });
}

// كلاس إضافي لتوزيع الطلبات حسب الحالة (مكتملة، ملغية، إلخ)
class OrderDistribution {
  final String status;
  final int count;
  final double percentage;
  final Color color;

  OrderDistribution(this.status, this.count, this.percentage, this.color);
}