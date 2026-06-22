import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'Core/Colors/app_colors.dart';
import 'Features/Auth/BLoC/auth_bloc.dart';
import 'Features/Auth/View/login_view.dart';
import 'Features/Categories/BLoC/categories_bloc.dart';
import 'Features/MainPage/BLoC/home_bloc.dart';
import 'Features/Orders/BLoC/orders_bloc.dart';
import 'Features/Report/BLoC/report_bloc.dart';
import 'Features/Report/BLoC/report_event.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeBloc>(create: (context) => HomeBloc()),
        BlocProvider<AuthBloc>(create: (context) => AuthBloc()),
        BlocProvider<OrdersBloc>(create: (context) => OrdersBloc()),
        BlocProvider<CategoriesBloc>(create: (context) => CategoriesBloc()),
        BlocProvider<ReportsBloc>(create: (context) => ReportsBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Expo App',
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Tajawal',
          primaryColor: AppColors().primary,
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors().primary),
          textTheme: TextTheme(
            bodyLarge: TextStyle(color: AppColors().titleText),
            bodyMedium: TextStyle(color: AppColors().titleText),
            titleLarge: TextStyle(color: AppColors().titleText, fontWeight: FontWeight.bold),
          ),
        ),
        home: LoginView(),
      ),
    );
  }
}