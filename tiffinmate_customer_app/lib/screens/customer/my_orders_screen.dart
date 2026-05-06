import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/order_provider.dart';
import '../../widgets/cards/order_card.dart';
import '../../widgets/empty_states/app_empty_state.dart';
import '../../core/theme/app_spacing.dart';
import '../../widgets/navigation/customer_bottom_nav.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
      ),
      body: Consumer<OrderProvider>(
        builder: (context, provider, child) {
          if (provider.orders.isEmpty) {
            return const AppEmptyState(
              title: 'No orders yet',
              message: 'Your trial and subscription requests will appear here.',
              icon: Icons.receipt_long_outlined,
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.s4),
            itemCount: provider.orders.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return OrderCard(order: provider.orders[index]);
            },
          );
        },
      ),
      bottomNavigationBar: const CustomerBottomNav(currentIndex: 1),
    );
  }
}
