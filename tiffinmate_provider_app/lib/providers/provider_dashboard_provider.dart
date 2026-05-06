import 'package:flutter/material.dart';
import '../models/provider_order_model.dart';

class ProviderDashboardProvider extends ChangeNotifier {
  int getPendingCount(List<ProviderOrderModel> orders) {
    return orders.where((o) => o.status == OrderStatus.pending).length;
  }

  int getAcceptedCount(List<ProviderOrderModel> orders) {
    return orders.where((o) => o.status == OrderStatus.accepted).length;
  }

  int getDeliveredCount(List<ProviderOrderModel> orders) {
    return orders.where((o) => o.status == OrderStatus.delivered).length;
  }

  int getRejectedCount(List<ProviderOrderModel> orders) {
    return orders.where((o) => o.status == OrderStatus.rejected).length;
  }

  int getCancelledCount(List<ProviderOrderModel> orders) {
    return orders.where((o) => o.status == OrderStatus.cancelled).length;
  }

  double calculateTodayEarnings(List<ProviderOrderModel> orders, double lunchPrice, double dinnerPrice) {
    double earnings = 0;
    final today = DateTime.now();
    final deliveredToday = orders.where((o) => 
      o.status == OrderStatus.delivered && 
      o.orderDate.year == today.year && 
      o.orderDate.month == today.month && 
      o.orderDate.day == today.day
    );

    for (var order in deliveredToday) {
      if (order.mealType == MealType.lunch) earnings += lunchPrice;
      if (order.mealType == MealType.dinner) earnings += dinnerPrice;
      if (order.mealType == MealType.both) earnings += (lunchPrice + dinnerPrice);
    }
    return earnings;
  }
}
