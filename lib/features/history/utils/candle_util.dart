import 'package:fxtm/features/history/models/candle/candle.dart';
import 'package:fxtm/features/history/models/forex_data/forex_data.dart';

class CandleUtil {
  static List<Candle> aggregateToCandles(List<ForexData> rawData, int timeframeInMinutes) {
    final List<Candle> candles = <Candle>[];
    final Map<int, List<ForexData>> groupedByTime = <int, List<ForexData>>{};

    for (final ForexData data in rawData) {
      final DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(data.timestamp);
      final int groupKey = (dateTime.hour * 60 + dateTime.minute) ~/ timeframeInMinutes;

      if (!groupedByTime.containsKey(groupKey)) {
        groupedByTime[groupKey] = <ForexData>[];
      }
      groupedByTime[groupKey]!.add(data);
    }

    groupedByTime.forEach((int groupKey, List<ForexData> groupData) {
      final DateTime openTime = DateTime.fromMillisecondsSinceEpoch(groupData.first.timestamp);
      final double open = groupData.first.price;
      double high = open;
      double low = open;
      final double close = groupData.last.price;
      final int volume = groupData.length;

      for (final ForexData data in groupData) {
        if (data.price > high) {
          high = data.price;
        }
        if (data.price < low) {
          low = data.price;
        }
      }
      candles.add(Candle(openTime: openTime, open: open, high: high, low: low, close: close, volume: volume));
    });

    return candles;
  }
}