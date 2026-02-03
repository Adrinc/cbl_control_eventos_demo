// TechSummit 2026 - Money formatting utilities
// Formats currency for ticket prices

import 'package:intl/intl.dart';

/// Formatea un número como moneda mexicana: "$1,250.00 MXN"
String formatMoney(double amount, {String currency = 'MXN'}) {
  final formatter = NumberFormat.currency(
    locale: 'es_MX',
    symbol: '\$',
    decimalDigits: 2,
  );
  return '${formatter.format(amount)} $currency';
}

/// Formatea como moneda sin decimales: "$1,250 MXN"
String formatMoneyInt(double amount, {String currency = 'MXN'}) {
  final formatter = NumberFormat.currency(
    locale: 'es_MX',
    symbol: '\$',
    decimalDigits: 0,
  );
  return '${formatter.format(amount)} $currency';
}

/// Formatea como moneda compacta: "$1.2K"
String formatMoneyCompact(double amount) {
  if (amount >= 1000000) {
    return '\$${(amount / 1000000).toStringAsFixed(1)}M';
  } else if (amount >= 1000) {
    return '\$${(amount / 1000).toStringAsFixed(1)}K';
  } else {
    return '\$${amount.toStringAsFixed(0)}';
  }
}

/// Formatea porcentaje: "85.5%"
String formatPercentage(double value) {
  return '${value.toStringAsFixed(1)}%';
}

/// Formatea número con separadores de miles: "1,250"
String formatNumber(int number) {
  final formatter = NumberFormat('#,###', 'es_MX');
  return formatter.format(number);
}
