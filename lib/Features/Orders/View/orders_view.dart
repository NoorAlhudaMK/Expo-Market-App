import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../Core/Colors/app_colors.dart';

import '../../../Core/Radius/AppRadius.dart';
import '../../../Data/OrdersModel.dart';
import '../BLoC/orders_bloc.dart';
import '../BLoC/orders_event.dart';
import '../BLoC/orders_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../Core/Colors/app_colors.dart';
import '../../../Core/Radius/AppRadius.dart';
import '../BLoC/orders_bloc.dart';
import '../BLoC/orders_event.dart';
import '../BLoC/orders_state.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        context.read<OrdersBloc>().add(
          FetchOrders(isCompleted: _tabController.index == 1),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildStatsRow(),
            TabBar(
              controller: _tabController,
              labelColor: AppColors.primaryBlue,
              unselectedLabelColor: Colors.grey,
              indicatorColor: AppColors.primaryBlue,
              tabs: const [
                Tab(text: "الحالية"),
                Tab(text: "المكتملة"),
              ],
            ),
            Expanded(
              child: BlocBuilder<OrdersBloc, OrdersState>(
                builder: (context, state) {
                  if (state is OrdersLoading)
                    return const Center(child: CircularProgressIndicator());
                  if (state is OrdersLoaded) {
                    return ListView.builder(
                      padding: const EdgeInsets.all(AppSizes.paddingMd),
                      itemCount: state.orders.length,
                      itemBuilder: (context, index) =>
                          _orderItem(state.orders[index]),
                    );
                  }
                  return const Center(child: Text("لا توجد طلبات"));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _orderItem(OrderModel order) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.paddingSm),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4),
        ],
      ),
      child: ExpansionTile(
        // تنسيق الرأس (العنوان)
        tilePadding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingMd),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFEFF6FF),
          child: Text(
            order.customerName[0],
            style: const TextStyle(color: AppColors.primaryBlue),
          ),
        ),
        shape: const Border(top: BorderSide.none, bottom: BorderSide.none),
        collapsedShape: const Border(
          top: BorderSide.none,
          bottom: BorderSide.none,
        ),
        title: Text(
          order.id,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          order.customerName,
          style: const TextStyle(fontSize: 12),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          ),
          child: Text(
            order.status,
            style: const TextStyle(fontSize: 10, color: AppColors.primaryBlue),
          ),
        ),
        children: [
          const Divider(height: 0.6),
          ListTile(
            leading: const Icon(Icons.phone, color: AppColors.primaryBlue),
            title: const Text(
              "اتصال",
              style: TextStyle(color: AppColors.primaryBlue),
            ),
            subtitle: Text("زبونة - 07712345678"),
            onTap: () {},
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSizes.paddingMd),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("دجاج كامل (2 كيلو)"), Text("10,000 د.ع")],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("زيت نباتي (1 لتر)"), Text("5,000 د.ع")],
                ),
              ],
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(AppSizes.paddingMd),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "الإجمالي",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  order.total,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() => Padding(
    padding: const EdgeInsets.all(AppSizes.paddingMd),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "مرحباً،\nمتجر الأمل",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.notifications_none,
            color: AppColors.primaryBlue,
          ),
        ),
      ],
    ),
  );

  Widget _buildStatsRow() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingMd),
    child: Row(
      children: [
        _statCard("39,900 د.ع", "إيرادات", AppColors.infoBlue),
        const SizedBox(width: 8),
        _statCard("2", "مكتملة", AppColors.successGreen),
        const SizedBox(width: 8),
        _statCard("3", "نشطة", AppColors.warningOrange),
      ],
    ),
  );

  Widget _statCard(String v, String l, Color c) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: c.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      ),
      child: Column(
        children: [
          Text(
            v,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: c,
              fontSize: 18,
            ),
          ),
          Text(l, style: const TextStyle(fontSize: 12)),
        ],
      ),
    ),
  );
}
