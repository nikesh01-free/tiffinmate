import '../constants/app_constants.dart';

class AppPriceFormatter {
  AppPriceFormatter._();

  static String formatPrice(num value) {
    return '${AppConstants.defaultCurrencySymbol}${value.toStringAsFixed(2)}';
  }

  static String formatMonthlyPrice(num value) {
    return '${formatPrice(value)}/mo';
  }

  static String formatPriceRange(num lunch, num dinner) {
    return '${formatPrice(lunch)} - ${formatPrice(dinner)}';
  }
}
