// TechSummit 2026 - Date formatting utilities
// Formats: "16 de enero del 2026 a las 17:30"

/// Formatea una fecha al formato español: "16 de enero del 2026 a las 17:30"
String formatDateTimeFull(DateTime dateTime) {
  final months = [
    'enero',
    'febrero',
    'marzo',
    'abril',
    'mayo',
    'junio',
    'julio',
    'agosto',
    'septiembre',
    'octubre',
    'noviembre',
    'diciembre'
  ];

  final day = dateTime.day;
  final month = months[dateTime.month - 1];
  final year = dateTime.year;
  final hour = dateTime.hour.toString().padLeft(2, '0');
  final minute = dateTime.minute.toString().padLeft(2, '0');

  return '$day de $month del $year a las $hour:$minute';
}

/// Formatea solo la fecha: "16 de enero del 2026"
String formatDateOnly(DateTime dateTime) {
  final months = [
    'enero',
    'febrero',
    'marzo',
    'abril',
    'mayo',
    'junio',
    'julio',
    'agosto',
    'septiembre',
    'octubre',
    'noviembre',
    'diciembre'
  ];

  final day = dateTime.day;
  final month = months[dateTime.month - 1];
  final year = dateTime.year;

  return '$day de $month del $year';
}

/// Formatea solo la hora: "17:30"
String formatTimeOnly(DateTime dateTime) {
  final hour = dateTime.hour.toString().padLeft(2, '0');
  final minute = dateTime.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

/// Formatea fecha corta: "16 Ene 2026"
String formatDateShort(DateTime dateTime) {
  final monthsShort = [
    'Ene',
    'Feb',
    'Mar',
    'Abr',
    'May',
    'Jun',
    'Jul',
    'Ago',
    'Sep',
    'Oct',
    'Nov',
    'Dic'
  ];

  final day = dateTime.day;
  final month = monthsShort[dateTime.month - 1];
  final year = dateTime.year;

  return '$day $month $year';
}

/// Formatea rango de fechas: "15-17 de Mayo"
String formatDateRange(DateTime start, DateTime end) {
  final months = [
    'Enero',
    'Febrero',
    'Marzo',
    'Abril',
    'Mayo',
    'Junio',
    'Julio',
    'Agosto',
    'Septiembre',
    'Octubre',
    'Noviembre',
    'Diciembre'
  ];

  if (start.month == end.month && start.year == end.year) {
    final month = months[start.month - 1];
    return '${start.day}-${end.day} de $month';
  } else {
    return '${formatDateShort(start)} - ${formatDateShort(end)}';
  }
}
