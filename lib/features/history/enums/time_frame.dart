enum TimeFrame {
  oneMinute,
  fiveMinutes,
  tenMinutes,
  fifteenMinutes,
  thirtyMinutes,
  oneHour,
}

extension TimeViewIntervalExtension on TimeFrame {
  int get inMinutes {
    switch (this) {
      case TimeFrame.oneMinute:
        return 1;
      case TimeFrame.fiveMinutes:
        return 5;
      case TimeFrame.tenMinutes:
        return 10;
      case TimeFrame.fifteenMinutes:
        return 15;
      case TimeFrame.thirtyMinutes:
        return 30;
      case TimeFrame.oneHour:
        return 60;
    }
  }

  String get label {
    switch (this) {
      case TimeFrame.oneMinute:
        return '1 min';
      case TimeFrame.fiveMinutes:
        return '5 min';
      case TimeFrame.tenMinutes:
        return '10 min';
      case TimeFrame.fifteenMinutes:
        return '15 min';
      case TimeFrame.thirtyMinutes:
        return '30 min';
      case TimeFrame.oneHour:
        return '1 hour';
    }
  }
}