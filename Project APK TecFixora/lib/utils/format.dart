/// Helper format angka & tanggal gaya Indonesia.
library;

const List<String> _shortDays = [
  'Sen',
  'Sel',
  'Rab',
  'Kam',
  'Jum',
  'Sab',
  'Min',
];

const List<String> _longDays = [
  'Senin',
  'Selasa',
  'Rabu',
  'Kamis',
  'Jumat',
  'Sabtu',
  'Minggu',
];

const List<String> _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'Mei',
  'Jun',
  'Jul',
  'Agu',
  'Sep',
  'Okt',
  'Nov',
  'Des',
];

/// 85000 -> "Rp 85.000"
String rupiah(int value) {
  final digits = value.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
    buffer.write(digits[i]);
  }
  return '${value < 0 ? '-' : ''}Rp $buffer';
}

String shortDay(DateTime date) => _shortDays[date.weekday - 1];

/// Label chip tanggal: "Hari ini", "Besok", atau "Sel 02".
String dateChipLabel(DateTime date, DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  final target = DateTime(date.year, date.month, date.day);
  final diff = target.difference(today).inDays;
  if (diff == 0) return 'Hari ini';
  if (diff == 1) return 'Besok';
  return '${shortDay(date)} ${date.day.toString().padLeft(2, '0')}';
}

/// "Selasa, 2 Des 2026"
String longDate(DateTime date) =>
    '${_longDays[date.weekday - 1]}, ${date.day} ${_months[date.month - 1]} ${date.year}';

/// "12:04" untuk label waktu di chat.
String clockLabel(DateTime time) =>
    '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
