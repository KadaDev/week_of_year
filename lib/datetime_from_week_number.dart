/// Create a local DateTime based on ISO year, week number, and optional week day.
///
/// Allows overflowing/underflowing the week numbers. For example: year 2023,
/// week 53 doesn't exist and will overflow to year 2024, week 1
///
/// If midnight doesn't exist on that date in the local time zone, the result is
/// adjusted in the same way as by the [DateTime] constructor. Use
/// [dateTimeUtcFromWeekNumber] to avoid this.
DateTime dateTimeFromWeekNumber(
  int year,
  int weekNumber, [
  int weekDay = DateTime.monday,
]) {
  return DateTime(year, 1, _dayOfJanuary(year, weekNumber, weekDay));
}

/// Create a UTC DateTime based on ISO year, week number, and optional week day.
///
/// Handles week numbers in the same way as [dateTimeFromWeekNumber], but the
/// result is always at midnight.
DateTime dateTimeUtcFromWeekNumber(
  int year,
  int weekNumber, [
  int weekDay = DateTime.monday,
]) {
  return DateTime.utc(year, 1, _dayOfJanuary(year, weekNumber, weekDay));
}

/// The day counted from the start of January, which can be outside of [1..31].
///
/// The DateTime constructors handle the overflow. DateTime.add() is not used
/// since it adds a duration, which is affected by daylight savings.
int _dayOfJanuary(int year, int weekNumber, int weekDay) {
  // January 4th is always in week 1
  final mondayOfWeek1 = 4 - (DateTime.utc(year, 1, 4).weekday - 1);
  return mondayOfWeek1 + 7 * (weekNumber - 1) + (weekDay - 1);
}
