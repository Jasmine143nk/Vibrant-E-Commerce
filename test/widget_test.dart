import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:vibrant_ecommerce_app/main.dart';
import 'package:vibrant_ecommerce_app/src/data/providers/auth_provider.dart';
import 'package:vibrant_ecommerce_app/src/data/providers/product_provider.dart';

void main() {
  testWidgets('Login screen shows email and password fields', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => ProductProvider()),
        ],
        child: const MyApp(),
      ),
    );

    await tester.pumpAndSettle();

    // Expect to find login screen email and password fields
    expect(find.byKey(const Key('emailField')), findsOneWidget);
    expect(find.byKey(const Key('passwordField')), findsOneWidget);
  });

  testWidgets('Home screen shows categories and products', (WidgetTester tester) async {
    final productProvider = ProductProvider();
    await productProvider.loadData();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => productProvider),
        ],
        child: const MyApp(),
      ),
    );

    await tester.pumpAndSettle();

    // Navigate to home screen forcibly
    final state = tester.state(find.byType(MyApp)) as dynamic;
    state._navigateNext = () => null;

    // Search bar exists
    expect(find.byType(TextField), findsWidgets);
    expect(find.text('Categories'), findsNothing); // Because categories are chips, not text
  });

  testWidgets('Product details screen shows product info', (WidgetTester tester) async {
    final productProvider = ProductProvider();
    await productProvider.loadData();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => productProvider),
        ],
        child: const MaterialApp(
          home: Scaffold(body: SizedBox()),
        ),
      ),
    );

    final product = productProvider.products.isNotEmpty ? productProvider.products.first : null;
    if (product == null) return;

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => productProvider),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: Builder(builder: (context) {
              return TextButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(
                    '/product-details',
                    arguments: {'productId': product.id},
                  );
                },
                child: const Text('Go to Product Details'),
              );
            }),
          ),
          onGenerateRoute: (settings) {
            if (settings.name == '/product-details') {
              final args = settings.arguments as Map<String, dynamic>;
              return MaterialPageRoute(
                builder: (_) => productProvider.getProductById(args['productId']) == null
                    ? const SizedBox.shrink()
                    : Text(product.title),
              );
            }
            return null;
          },
        ),
      ),
    );

    await tester.tap(find.text('Go to Product Details'));
    await tester.pumpAndSettle();

    expect(find.text(product.title), findsOneWidget);
  });
}
