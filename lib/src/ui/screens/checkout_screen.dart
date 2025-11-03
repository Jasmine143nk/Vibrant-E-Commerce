import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/colors.dart';
import '../../core/utils/validators.dart';
import '../../data/providers/cart_provider.dart';
import '../../data/providers/order_provider.dart';
import '../widgets/custom_buttons.dart';
import '../widgets/error_message.dart';
import '../widgets/loading_indicator.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _addressController = TextEditingController();
  String _paymentMethod = 'Mock Payment';

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);

    if (!_formKey.currentState!.validate()) return;

    final items = cartProvider.items.values.toList();
    final totalAmount = cartProvider.totalPrice;

    await orderProvider.placeOrder(
      userId: 'guest-user',
      items: items,
      totalAmount: totalAmount,
    );

    if (orderProvider.error != null) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(orderProvider.error!)));
      return;
    }

    cartProvider.clearCart();

    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Order placed successfully!')));
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final orderProvider = Provider.of<OrderProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: cartProvider.items.isEmpty
          ? const Center(
              child: Text(
                'Your cart is empty',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Shipping Address',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _addressController,
                          maxLines: 3,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: 'Enter your shipping address',
                          ),
                          validator: (value) {
                            if (!Validators.isNotEmpty(value)) {
                              return 'This field is required';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Payment Method',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          // 'value' is deprecated for form fields; use initialValue
                          initialValue: _paymentMethod,
                          items: const [
                            DropdownMenuItem(
                              value: 'Mock Payment',
                              child: Text('Mock Payment (Demo)'),
                            ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              _paymentMethod = value ?? 'Mock Payment';
                            });
                          },
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'This is a mock payment for demonstration purposes.',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(height: 24),
                        if (orderProvider.error != null)
                          ErrorMessage(
                            message: orderProvider.error!,
                            onRetry: _placeOrder,
                          ),
                        if (orderProvider.isPlacingOrder)
                          const Center(child: LoadingIndicator()),
                        if (!orderProvider.isPlacingOrder)
                          CustomElevatedButton(
                            text: 'Place Order',
                            onPressed: _placeOrder,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
