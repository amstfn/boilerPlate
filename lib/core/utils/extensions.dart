extension StringExtensions on String {
  bool get isNullOrEmpty => isEmpty;
  bool get isNotNullOrEmpty => !isEmpty;
}

extension DateTimeExtensions on DateTime {
  bool isAfterOrEqual(DateTime other) => isAfter(other) || isAtSameMomentAs(other);
  bool isBeforeOrEqual(DateTime other) => isBefore(other) || isAtSameMomentAs(other);
}

