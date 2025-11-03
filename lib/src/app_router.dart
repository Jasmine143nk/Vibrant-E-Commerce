import 'package:flutter/material.dart';

import 'ui/screens/cart_screen.dart';
import 'ui/screens/checkout_screen.dart';
import 'ui/screens/home_screen.dart';
import 'ui/screens/order_history_screen.dart';
import 'ui/screens/product_details_screen.dart';
import 'ui/screens/profile_screen.dart';
import 'ui/screens/wishlist_screen.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
  static const String home = '/';
  static const String productDetails = '/product-details';
  static const String cart = '/cart';
  static const String wishlist = '/wishlist';
  static const String profile = '/profile';
  static const String orders = '/orders';
  static const String checkout = '/checkout';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case productDetails:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args == null || !args.containsKey('productId')) {
          return _errorRoute('Missing productId argument');
        }
        return MaterialPageRoute(
          builder: (_) =>
              ProductDetailsScreen(productId: args['productId'] as String),
        );
      case cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case wishlist:
        return MaterialPageRoute(builder: (_) => const WishlistScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case orders:
        return MaterialPageRoute(builder: (_) => const OrderHistoryScreen());
      case checkout:
        return MaterialPageRoute(builder: (_) => const CheckoutScreen());
      default:
        return _errorRoute('Route not found');
    }
  }

  static Route<dynamic> _errorRoute(String message) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: Center(
          child: Text(
            message,
            style: const TextStyle(fontSize: 18, color: Colors.red),
          ),
        ),
      ),
    );
  }
}
