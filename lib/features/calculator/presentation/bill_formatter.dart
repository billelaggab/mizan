import 'package:intl/intl.dart';

/// Formats bill numbers with locale-aware separators.
///
/// Every language uses Latin digits (including Arabic/Algeria) and the decimal
/// and grouping separators of its locale: `1,420.19` in English, `1 420,19`
/// in French, `1.420,19` in Arabic (Algeria), Spanish and German.
class BillFormatter {
  BillFormatter(this.languageCode)
    : _amount = NumberFormat('#,##0.00', _intlLocale(languageCode)),
      _quantity = NumberFormat('#,##0.###', _intlLocale(languageCode)),
      _price = NumberFormat('#,##0.####', _intlLocale(languageCode));

  /// Language code of the current locale (`ar`, `en`, `fr`, `es`, `de`).
  final String languageCode;

  final NumberFormat _amount;
  final NumberFormat _quantity;
  final NumberFormat _price;

  static String _intlLocale(String languageCode) => switch (languageCode) {
    'ar' => 'ar_DZ',
    'fr' => 'fr_FR',
    'es' => 'es_ES',
    'de' => 'de_DE',
    _ => 'en_US',
  };

  /// Money amount with two decimals (`1,420.19`).
  String amount(double value) => _amount.format(value);

  /// Quantity with up to three decimals and no trailing zeros (`126.5`).
  String quantity(double value) => _quantity.format(value);

  /// Unit price with up to four decimals (`1.7787`, `1.205`).
  String price(double value) => _price.format(value);

  /// Amount with currency, isolated left-to-right so it renders correctly
  /// inside right-to-left layouts.
  String money(double value, String currency) {
    final String sign = value < 0 ? '\u2212' : '';
    return '\u2066$sign${amount(value.abs())} $currency\u2069';
  }

  /// Positive deduction amount rendered with a leading minus sign.
  String deduction(double value, String currency) =>
      '\u2066\u2212${amount(value.abs())} $currency\u2069';
}
