extension DateWeekExtensions on DateTime {
  /// The ISO 8601 week of year [1..53].
  ///
  /// Algorithm from https://en.wikipedia.org/wiki/ISO_week_date#Algorithms
  ///
  /// The week may belong to the preceding or following year. Use [weekYear],
  /// not [year], when combining the week number with a year.
  int get weekOfYear {
    final weekday = this.weekday;

    if (_isInFirstWeekOfNextYear(weekday)) {
      return 1;
    }

    // Add 3 to always compare with January 4th, which is always in week 1
    // Add 7 to index weeks starting with 1 instead of 0
    final ordinal = ordinalDate;
    final woy = (ordinal - weekday + 10) ~/ 7;
    if (woy != 0) {
      return woy;
    }

    // If the week number equals zero, it means that the given date belongs to the preceding (week-based) year.
    // Count the days from the start of that year instead.
    final daysInPrecedingYear = _isLeapYear(year - 1) ? 366 : 365;
    return (ordinal + daysInPrecedingYear - weekday + 10) ~/ 7;
  }

  /// The ISO 8601 week-based year, the year which [weekOfYear] belongs to.
  ///
  /// Differs from [year] for some dates around the new year. For example,
  /// January 1st 2027 is in week 53 of 2026.
  int get weekYear {
    final weekday = this.weekday;

    if (_isInFirstWeekOfNextYear(weekday)) {
      return year + 1;
    }

    // The Thursday of this week is in December
    if (month == 1 && day - weekday < -3) {
      return year - 1;
    }

    return year;
  }

  /// A week belongs to the year its Thursday is in, so if the Monday is
  /// December 29th or later the week is the first one of the following year.
  bool _isInFirstWeekOfNextYear(int weekday) =>
      month == 12 && day - weekday >= 28;

  /// The ordinal date, the number of days since December 31st the previous year.
  ///
  /// January 1st has the ordinal date 1
  ///
  /// December 31st has the ordinal date 365, or 366 in leap years
  int get ordinalDate {
    const offsets = [0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334];
    return offsets[month - 1] + day + (isLeapYear && month > 2 ? 1 : 0);
  }

  /// True if this date is on a leap year.
  bool get isLeapYear => _isLeapYear(year);
}

bool _isLeapYear(int year) =>
    year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
