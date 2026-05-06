class WhatsAppHelper {
  WhatsAppHelper._();

  static Uri buildProviderInquiryUrl({
    required String phone,
    required String kitchenName,
  }) {
    final cleanPhone = phone.replaceAll(RegExp(r'[^0-9]'), '');
    final text = 'Hello $kitchenName, I am interested in your tiffin service. Can you please provide more details?';
    final encodedText = Uri.encodeComponent(text);
    return Uri.parse('https://wa.me/$cleanPhone?text=$encodedText');
  }
}
