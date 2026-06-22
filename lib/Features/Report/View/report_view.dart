import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Core/Colors/app_colors.dart';
import '../../../Data/CategoriesModel.dart';
import '../../../Data/ReportModel.dart';
import '../BLoC/report_bloc.dart';
import '../BLoC/report_event.dart';
import '../BLoC/report_state.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  @override
  void initState() {
    super.initState();
    context.read<ReportsBloc>().add(FetchReports());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: const Text("التقارير المالية"),
        automaticallyImplyActions: false,
        automaticallyImplyLeading: false,
        elevation: 0,
      ),
      body: BlocBuilder<ReportsBloc, ReportsState>(
        builder: (context, state) {
          if (state is ReportsLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is ReportsLoaded) {
            final data = state.reportData;
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildStatsGrid(data),
                const SizedBox(height: 20),
                _buildRevenueChart(data.weeklyRevenue),
                const SizedBox(height: 20),
                _buildBarChartSection(data.weeklyRevenue),
                const SizedBox(height: 20),
                _buildPieChartSection(data.orderDistribution),
                const SizedBox(height: 20),
                _buildOrderDistribution(data.orderDistribution),
                const SizedBox(height: 20),
                _buildTopProducts(data.topProducts),
              ],
            );
          }
          return const Center(child: Text("خطأ في تحميل البيانات"));
        },
      ),
    );
  }

  Widget _buildStatsGrid(ReportData data) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 1.4,
      children: [
        _statCard(
          "إجمالي الإيرادات",
          "${data.totalRevenue} د.ع",
          "${data.revenueChange}%",
          Icons.monetization_on,
        ),
        _statCard(
          "إجمالي الطلبات",
          "${data.totalOrders}",
          "${data.ordersChange}%",
          Icons.shopping_bag,
        ),
        _statCard(
          "معدل الإتمام",
          "${data.completionRate}%",
          "${data.completionRateChange}%",
          Icons.check_circle,
        ),
        _statCard(
          "متوسط قيمة الطلب",
          "${data.avgOrderValue} د.ع",
          "${data.avgOrderValueChange}%",
          Icons.trending_up,
        ),
      ],
    );
  }

  Widget _statCard(String title, String value, String change, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: AppColors.primaryBlue),
              const Spacer(),
              Text(
                change,
                style: TextStyle(
                  color: change.contains("-") ? Colors.red : Colors.green,
                  fontSize: 10,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          Text(title, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildOrderDistribution(List<OrderDistribution> distribution) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "توزيع حالة الطلبات",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...distribution.map(
            (d) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: d.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(d.status),
                  const Spacer(),
                  Text("${d.count} طلب"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopProducts(List<ProductItem> products) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: products
            .map(
              (p) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(
                  child: Icon(Icons.shopping_cart, size: 16),
                ),
                title: Text(p.name, style: const TextStyle(fontSize: 14)),
                trailing: Text(
                  p.price,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildRevenueChart(List<double> data) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "عدد الطلبات",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 16),

          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipColor: (group) => AppColors.primaryBlue,
                    tooltipPadding: const EdgeInsets.all(8),
                    getTooltipItems: (List<LineBarSpot> touchedSpots) {
                      return touchedSpots.map((spot) {
                        return LineTooltipItem(
                          spot.y.toString(),
                          const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      }).toList();
                    },
                  ),
                ),
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: data
                        .asMap()
                        .entries
                        .map((e) => FlSpot(e.key.toDouble(), e.value / 100))
                        .toList(),
                    isCurved: true,
                    color: AppColors.primaryBlue,
                    barWidth: 3,
                    dotData: const FlDotData(
                      show: true,
                    ), // إظهار النقاط لتسهيل اللمس
                    belowBarData: BarAreaData(
                      show: true,
                      color: AppColors.primaryBlue.withOpacity(0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBarChartSection(List<double> data) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("الإيرادات", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: 12, // يفضل تعديلها ديناميكياً بناءً على أكبر قيمة لديك

                // 1. إخفاء الخطوط الشبكية (Grid)
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),

                // 2. تخصيص لون مربع التلميح (Tooltip)
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (group) => AppColors.primaryBlue, // لون المربع (رمادي مزرق كما في الصورة)
                    tooltipPadding: const EdgeInsets.all(8),
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      return BarTooltipItem(
                        rod.toY.toString(), // القيمة التي ستظهر
                        const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      );
                    },
                  ),
                ),

                barGroups: data.asMap().entries.map((e) {
                  return BarChartGroupData(
                    x: e.key,
                    barRods: [
                      BarChartRodData(
                        toY: e.value / 50,
                        color: AppColors.primaryBlue,
                        width: 16,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPieChartSection(List<OrderDistribution> dist) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("توزيع الطلبات حسب الحالة", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: dist.map((d) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Container(width: 10, height: 10, decoration: BoxDecoration(color: d.color, shape: BoxShape.circle)),
                        const SizedBox(width: 8),
                        Text(d.status, style: const TextStyle(fontSize: 13)),
                        const Spacer(),
                        Text("(${d.percentage.toInt()}%) ${d.count}", style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  )).toList(),
                ),
              ),
              const SizedBox(width: 20),
              SizedBox(
                height: 120,
                width: 120,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 4, // مسافة صغيرة بين الأجزاء
                    centerSpaceRadius: 40, // هذا هو السر: كلما زاد هذا الرقم أصبح الشكل "دونات"
                    sections: dist.map((d) => PieChartSectionData(
                      color: d.color,
                      value: d.percentage,
                      title: '', // نخفي العنوان داخل الدائرة
                      radius: 20, // سمك الحلقة
                    )).toList(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }}
