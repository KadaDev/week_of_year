# week_of_year

Fast dependency-free extension methods to get the ISO 8601 week of year from a dart DateTime object.

Also includes functions to create a local or UTC DateTime from a year and week number.

```dart
import 'package:week_of_year/week_of_year.dart';

void main() {
  final date = DateTime.now();
  print(date.weekOfYear); // Get the iso week of year
  print(date.weekYear); // Get the year that the iso week belongs to
  print(date.ordinalDate); // Get the ordinal date
  print(date.isLeapYear); // Is this a leap year?

  final DateTime dateFromWeekNumber = dateTimeFromWeekNumber(2023, 13, DateTime.tuesday);
  print(dateFromWeekNumber); // 2023-03-28 00:00:00.000

  // The same date in UTC, independent of the local time zone
  print(dateTimeUtcFromWeekNumber(2023, 13, DateTime.tuesday)); // 2023-03-28 00:00:00.000Z
}
```

Around the new year, the ISO week can belong to a different year than the date. January 1st 2027 is in week 53 of 2026, so use `weekYear` instead of `year` together with `weekOfYear`.
