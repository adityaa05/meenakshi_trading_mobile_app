class PriceUtils {
  static double? _toDouble(String? value) {
    if (value == null || value.isEmpty) return null;
    return double.tryParse(value);
  }

  static PriceInfo calculatePrice(String? priceStr, String? discountStr) {
    final price = _toDouble(priceStr);
    final discount = _toDouble(discountStr);

    if (price == null) {
      return PriceInfo(
        originalPrice: null,
        discountedPrice: null,
        discount: null,
      );
    }

    if (discount == null || discount <= 0) {
      return PriceInfo(
        originalPrice: price,
        discountedPrice: null,
        discount: null,
      );
    }

    final discountedPrice = price - (price * (discount / 100));
    return PriceInfo(
      originalPrice: price,
      discountedPrice: discountedPrice,
      discount: discount,
    );
  }
}

class PriceInfo {
  final double? originalPrice;
  final double? discountedPrice;
  final double? discount;

  PriceInfo({this.originalPrice, this.discountedPrice, this.discount});
}
