import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/order_provider.dart';
import '../../providers/mock_auth_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/buttons/app_button.dart';
import '../../widgets/inputs/app_input.dart';
import '../../models/order_model.dart';

class ReviewScreen extends StatefulWidget {
  final String orderId;

  const ReviewScreen({super.key, required this.orderId});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  int _rating = 0;
  final _commentController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _submitReview() async {
    if (_rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select rating.'), backgroundColor: AppColors.error),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      final orderProvider = context.read<OrderProvider>();
      final authProvider = context.read<MockAuthProvider>();

      final success = await orderProvider.submitReview(
        orderId: widget.orderId,
        customerId: authProvider.currentUser?.id ?? 'guest',
        rating: _rating,
        comment: _commentController.text.trim(),
      );

      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Review submitted successfully.'), backgroundColor: AppColors.success),
          );
          Navigator.pop(context);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(orderProvider.errorMessage ?? 'Submission failed'), backgroundColor: AppColors.error),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final order = context.read<OrderProvider>().getOrderById(widget.orderId);

    if (order == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Order not found.')),
      );
    }

    if (order.status != OrderStatus.completed) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('You can review after completed order.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Review'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.s6),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(order.providerName, style: AppTextStyles.xl),
              Text(
                '${order.orderType == OrderType.trial ? 'Trial' : 'Subscription'} - ${order.mealType}',
                style: AppTextStyles.sm.copyWith(color: AppColors.neutral500),
              ),
              const SizedBox(height: 32),
              
              Text('How was your experience?', style: AppTextStyles.base.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    iconSize: 40,
                    onPressed: () => setState(() => _rating = index + 1),
                    icon: Icon(
                      index < _rating ? Icons.star : Icons.star_border,
                      color: index < _rating ? Colors.amber : AppColors.neutral300,
                    ),
                  );
                }),
              ),
              const SizedBox(height: 32),
              
              AppInput(
                label: 'Comment (Optional)',
                hintText: 'Share your thoughts about the food and service...',
                controller: _commentController,
                maxLines: 4,
                validator: (val) {
                  if (val != null && val.length > 300) {
                    return 'Review comment must be under 300 characters.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 40),
              
              Consumer<OrderProvider>(
                builder: (context, provider, _) {
                  return AppButton(
                    label: 'Submit Review',
                    isLoading: provider.isLoading,
                    onPressed: _submitReview,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
