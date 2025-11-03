import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/strings.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/order_model.dart';
import '../../data/providers/order_provider.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'shipped':
        return Colors.blue;
      case 'delivered':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _statusText(String status) {
    return status;
  }

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.orderHistory)),
      body: orderProvider.orders.isEmpty
          ? const Center(
              child: Text(
                'No past orders',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          : ListView.builder(
              itemCount: orderProvider.orders.length,
              itemBuilder: (context, index) {
                final order = orderProvider.orders[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 16,
                  ),
                  elevation: 2,
                  child: ListTile(
                    title: Text(
                      'Order #${order.orderId}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          'Items: ${order.items.fold<int>(0, (sum, item) => sum + item.quantity)}',
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Total: ${Formatters.formatCurrency(order.totalAmount)}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Ordered on: ${Formatters.formatDate(order.orderDate)}',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                    trailing: Chip(
                      label: Text(
                        _statusText(order.status),
                        style: const TextStyle(color: Colors.white),
                      ),
                      backgroundColor: _statusColor(order.status),
                    ),
                    onTap: () {
                      _showOrderDetailsDialog(context, order);
                    },
                  ),
                );
              },
            ),
    );
  }

  void _showOrderDetailsDialog(BuildContext context, OrderModel order) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Order #${order.orderId} Details'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Status: ${_statusText(order.status)}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text('Order Date: ${Formatters.formatDate(order.orderDate)}'),
                if (order.deliveryDate != null)
                  Text(
                    'Delivery Date: ${Formatters.formatDate(order.deliveryDate!)}',
                  ),
                const SizedBox(height: 16),
                const Text(
                  'Items:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                ...order.items.map((item) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      '${item.quantity} x ${item.productId} @ ₹${item.priceAtAddition.toStringAsFixed(2)}',
                    ),
                  );
                }),
                const SizedBox(height: 16),
                Text(
                  'Total Amount: ${Formatters.formatCurrency(order.totalAmount)}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(AppStrings.cancel),
            ),
          ],
        );
      },
    );
  }
}
