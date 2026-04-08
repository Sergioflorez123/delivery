import 'package:flutter/material.dart';

import 'routes/app_routes.dart';
import 'screens/burger_customize_screen.dart';
import 'screens/customer_support_screen.dart';
import 'screens/home_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/popup_message_screen.dart';
import 'screens/product_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/user_profile_screen.dart';
import 'theme/foodgo_colors.dart';

class DeliveryApp extends StatelessWidget {
  const DeliveryApp({super.key});

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final name = settings.name;
    if (name == null) return null;

    if (name == AppRoutes.splash) {
      return MaterialPageRoute<void>(
        builder: (_) => const SplashScreen(),
        settings: settings,
      );
    }
    if (name == AppRoutes.home) {
      return MaterialPageRoute<void>(
        builder: (_) => const HomeScreen(),
        settings: settings,
      );
    }
    if (name == AppRoutes.payment) {
      return MaterialPageRoute<void>(
        builder: (_) => const PaymentScreen(),
        settings: settings,
      );
    }
    if (name == AppRoutes.popupMessage) {
      return MaterialPageRoute<void>(
        builder: (_) => const PopupMessageScreen(),
        settings: settings,
        fullscreenDialog: true,
      );
    }
    if (name == AppRoutes.userProfile) {
      return MaterialPageRoute<void>(
        builder: (_) => const UserProfileScreen(),
        settings: settings,
      );
    }
    if (name == AppRoutes.customerSupport) {
      return MaterialPageRoute<void>(
        builder: (_) => const CustomerSupportScreen(),
        settings: settings,
      );
    }
    if (name == AppRoutes.burgerCustomize) {
      return MaterialPageRoute<void>(
        builder: (_) => const BurgerCustomizeScreen(),
        settings: settings,
      );
    }

    if (name.startsWith('${AppRoutes.product}/')) {
      final idStr = name.substring(AppRoutes.product.length + 1);
      final id = int.tryParse(idStr);
      if (id != null && id >= 1 && id <= 5) {
        return MaterialPageRoute<void>(
          builder: (_) => ProductScreen(productId: id),
          settings: settings,
        );
      }
    }

    return MaterialPageRoute<void>(
      builder: (_) => const Scaffold(
        body: Center(child: Text('Ruta no encontrada')),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Foodgo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: FoodgoColors.primary,
          primary: FoodgoColors.primary,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: FoodgoColors.surface,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          scrolledUnderElevation: 0,
        ),
      ),
      initialRoute: AppRoutes.splash,
      onGenerateRoute: onGenerateRoute,
    );
  }
}
