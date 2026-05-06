import '../constants/app_constants.dart';

class AppPriceFormatter {
  AppPriceFormatter._();

  static String formatPrice(num value) {
    return '${AppConstants.defaultCurrencySymbol}${value.toStringAsFixed(0)}';
  }

  static String formatMonthlyPrice(num value) {
    return '${AppConstants.defaultCurrencySymbol}${value.toStringAsFixed(0)}/month';
  }
}
