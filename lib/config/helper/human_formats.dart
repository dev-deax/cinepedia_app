import 'package:intl/intl.dart';

class HumanFormats {
  static String number(double number, [int decimalDigits = 0]) {
    final formatterNumber = NumberFormat.compactCurrency(
      locale: 'en',
      symbol: '',
      decimalDigits: decimalDigits,
    ).format(number);
    return formatterNumber;
  }
}
