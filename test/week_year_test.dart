import 'package:test/test.dart';

import 'package:week_of_year/week_of_year.dart';

void t(int year, int month, int day, int weekYear, int weekOfYear) {
  test('$year-$month-$day is in week $weekOfYear of $weekYear', () {
    for (final date in [
      DateTime(year, month, day),
      DateTime.utc(year, month, day),
      DateTime.utc(year, month, day, 23, 59, 59),
    ]) {
      expect(date.weekYear, weekYear, reason: '$date');
      expect(date.weekOfYear, weekOfYear, reason: '$date');
    }
  });
}

void main() {
  group('year boundaries', () {
    // The last week of a leap year with 53 weeks
    t(2020, 12, 27, 2020, 52);
    t(2020, 12, 28, 2020, 53);
    t(2021, 1, 3, 2020, 53);
    t(2021, 1, 4, 2021, 1);
    // The last week of a common year with 53 weeks
    t(2026, 12, 28, 2026, 53);
    t(2026, 12, 31, 2026, 53);
    t(2027, 1, 1, 2026, 53);
    t(2027, 1, 3, 2026, 53);
    t(2027, 1, 4, 2027, 1);
    // The earliest and latest possible starts of week 1
    t(2024, 12, 29, 2024, 52);
    t(2024, 12, 30, 2025, 1);
    t(2025, 12, 28, 2025, 52);
    t(2025, 12, 29, 2026, 1);
    t(2018, 12, 31, 2019, 1);
    // January 1st in week 52
    t(2022, 1, 2, 2021, 52);
    t(2022, 1, 3, 2022, 1);
  });

  // The calendar repeats every 400 years
  test('every week in a 400 year cycle', () {
    var weekYear = 1999;
    var week = 52;
    // January 3rd 2000 is a Monday
    for (var offset = 0; offset < 400 * 365 + 97; offset += 7) {
      // A week belongs to the year its Thursday is in
      final thursday = DateTime.utc(2000, 1, 3 + offset + 3);
      week = thursday.year == weekYear ? week + 1 : 1;
      weekYear = thursday.year;

      for (var weekDay = 1; weekDay <= 7; weekDay++) {
        final date = DateTime.utc(2000, 1, 3 + offset + weekDay - 1);
        expect(date.weekYear, weekYear, reason: '$date');
        expect(date.weekOfYear, week, reason: '$date');
        expect(
          dateTimeUtcFromWeekNumber(weekYear, week, weekDay),
          date,
          reason: '$weekYear-W$week-$weekDay',
        );
      }
    }
  });
}
