import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'features/auth/provider/auth_provider.dart';
import 'features/meals/provider/meals_provider.dart';
import 'features/cart/provider/cart_provider.dart';
import 'features/orders/provider/orders_provider.dart';
import 'features/reviews/provider/reviews_provider.dart';
import 'features/cooks/provider/cooks_provider.dart';

void main() {
  runApp(const FasoFoodApp());
}

class FasoFoodApp extends StatefulWidget {
  const FasoFoodApp({super.key});

  @override
  State<FasoFoodApp> createState() => _FasoFoodAppState();
}

class _FasoFoodAppState extends State<FasoFoodApp> {
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _appRouter = AppRouter();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => MealsProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => OrdersProvider()),
        ChangeNotifierProvider(create: (_) => ReviewsProvider()),
        ChangeNotifierProvider(create: (_) => CooksProvider()),
      ],
      child: MaterialApp.router(
        title: 'Faso Food',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: _appRouter.router,
      ),
    );
  }
}