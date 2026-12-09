import 'package:intl/intl.dart';

class CurrencyHelper {
  static final NumberFormat _formatter = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  static String format(num amount) {
    return _formatter.format(amount);
  }

  static String terbilang(int number) {
    if (number == 0) return 'Nol Rupiah';
    const words = [
      '',
      'Satu',
      'Dua',
      'Tiga',
      'Empat',
      'Lima',
      'Enam',
      'Tujuh',
      'Delapan',
      'Sembilan',
      'Sepuluh',
      'Sebelas'
    ];

    String convert(int n) {
      if (n < 12) {
        return words[n];
      } else if (n < 20) {
        return '${convert(n - 10)} Belas';
      } else if (n < 100) {
        return '${convert(n ~/ 10)} Puluh ${convert(n % 10)}'.trim();
      } else if (n < 200) {
        return 'Seratus ${convert(n - 100)}'.trim();
      } else if (n < 1000) {
        return '${convert(n ~/ 100)} Ratus ${convert(n % 100)}'.trim();
      } else if (n < 2000) {
        return 'Seribu ${convert(n - 1000)}'.trim();
      } else if (n < 1000000) {
        return '${convert(n ~/ 1000)} Ribu ${convert(n % 1000)}'.trim();
      } else if (n < 1000000000) {
        return '${convert(n ~/ 1000000)} Juta ${convert(n % 1000000)}'.trim();
      } else {
        return '${convert(n ~/ 1000000000)} Miliar ${convert(n % 1000000000)}'.trim();
      }
    }

    final res = convert(number).replaceAll(RegExp(r'\s+'), ' ').trim();
    return '$res Rupiah';
  }
}
